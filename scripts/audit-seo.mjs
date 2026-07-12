import fs from 'node:fs';
import path from 'node:path';

const root = path.resolve(import.meta.dirname, '..');

const primaryPages = [
  'index.html',
  'revealedplus/index.html',
  'songseed/index.html',
  'typetalk/index.html',
  'catalystiq/index.html',
  'revealedplus/privacy_policy/index.html',
  'revealedplus/terms_of_service/index.html',
  'revealedplus/support/index.html',
  'songseed/privacy/index.html',
  'songseed/terms/index.html',
  'songseed/support/index.html',
  'catalystiq/privacy/index.html',
  'catalystiq/terms/index.html',
  'catalystiq/support/index.html',
  'typetalk_privacy_policy/index.html',
  'typetalk_terms_of_service/index.html',
  'typetalk_support/index.html',
];

function walkGuides(dir, out = []) {
  for (const entry of fs.readdirSync(dir, { withFileTypes: true })) {
    if (entry.name === '.git') continue;
    const full = path.join(dir, entry.name);
    if (entry.isDirectory()) walkGuides(full, out);
    else if (entry.name === 'index.html' && full.includes(`${path.sep}guides${path.sep}`)) out.push(full);
  }
  return out;
}

const pages = [...primaryPages.map((rel) => path.join(root, rel)), ...walkGuides(root)];
const errors = [];

for (const file of pages) {
  if (!fs.existsSync(file)) {
    errors.push(`${path.relative(root, file)} -> missing file`);
    continue;
  }
  const relative = path.relative(root, file);
  const source = fs.readFileSync(file, 'utf8');
  const title = source.match(/<title>([^<]+)<\/title>/)?.[1] ?? '';
  const description = source.match(/<meta name="description" content="([^"]+)"/)?.[1] ?? '';
  const canonical = source.match(/<link rel="canonical" href="([^"]+)"/)?.[1] ?? '';
  const robots = source.match(/<meta name="robots" content="([^"]+)"/)?.[1] ?? '';
  const h1Count = [...source.matchAll(/<h1(?:\s|>)/g)].length;
  const hasOg = source.includes('og:title');
  const hasJsonLd = source.includes('application/ld+json');

  if (!title || title.length > 65) errors.push(`${relative} -> title missing or longer than 65 characters`);
  if (!description || description.length < 100 || description.length > 170) {
    errors.push(`${relative} -> meta description should be 100-170 characters (got ${description.length || 0})`);
  }
  if (!canonical.startsWith('https://dreamingabovelabs.com/')) errors.push(`${relative} -> canonical URL missing`);
  if (!robots.includes('index')) errors.push(`${relative} -> robots should allow indexing`);
  if (h1Count !== 1) errors.push(`${relative} -> expected one H1, found ${h1Count}`);
  if (relative.includes('/guides/') && !hasOg) errors.push(`${relative} -> missing Open Graph tags`);
  if ((relative === 'index.html' || relative.endsWith('/index.html')) && !relative.includes('/guides/') && !hasJsonLd && !relative.includes('privacy') && !relative.includes('terms') && !relative.includes('support')) {
    if (!['revealedplus/privacy_policy/index.html', 'revealedplus/terms_of_service/index.html'].includes(relative)) {
      // landing + homepage should have JSON-LD
      if (['index.html', 'revealedplus/index.html', 'songseed/index.html', 'typetalk/index.html', 'catalystiq/index.html'].includes(relative) && !hasJsonLd) {
        errors.push(`${relative} -> missing JSON-LD`);
      }
    }
  }
}

if (errors.length) {
  console.error(errors.join('\n'));
  process.exit(1);
}

console.log(`SEO audit passed for ${pages.length} primary pages.`);
