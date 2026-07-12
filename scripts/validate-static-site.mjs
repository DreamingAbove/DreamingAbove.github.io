import fs from 'node:fs';
import path from 'node:path';
import { spawnSync } from 'node:child_process';

const root = path.resolve(import.meta.dirname, '..');
const html = [];
const appRoots = new Set(['revealedplus', 'songseed', 'typetalk', 'catalystiq']);
function walk(dir) {
  for (const entry of fs.readdirSync(dir, { withFileTypes: true })) {
    if (entry.name === '.git') continue;
    const full = path.join(dir, entry.name);
    if (entry.isDirectory()) walk(full);
    else if (entry.name.endsWith('.html')) {
      const relative = path.relative(root, full);
      const [app, section] = relative.split(path.sep);
      if (appRoots.has(app) && (section === 'index.html' || section === 'guides')) html.push(full);
    }
  }
}
walk(root);

const errors = [];
for (const file of html) {
  const source = fs.readFileSync(file, 'utf8');
  const relative = path.relative(root, file);
  const title = source.match(/<title>([^<]+)<\/title>/)?.[1] ?? '';
  const description = source.match(/<meta name="description" content="([^"]+)"/)?.[1] ?? '';
  const canonical = source.match(/<link rel="canonical" href="([^"]+)"/)?.[1] ?? '';
  const h1Count = [...source.matchAll(/<h1(?:\s|>)/g)].length;
  if (!title || title.length > 65) errors.push(`${relative} -> title missing or longer than 65 characters`);
  if (!description || description.length < 100 || description.length > 170) errors.push(`${relative} -> meta description should be 100-170 characters`);
  if (!canonical.startsWith('https://dreamingabovelabs.com/')) errors.push(`${relative} -> canonical URL missing`);
  if (h1Count !== 1) errors.push(`${relative} -> expected one H1, found ${h1Count}`);
  for (const match of source.matchAll(/(?:href|src)="([^"]+)"/g)) {
    const value = match[1];
    if (/^(?:https?:|mailto:|tel:|#|data:)/.test(value)) continue;
    const clean = value.split(/[?#]/)[0];
    let target = path.resolve(path.dirname(file), clean);
    if (clean.endsWith('/') || (fs.existsSync(target) && fs.statSync(target).isDirectory())) target = path.join(target, 'index.html');
    if (!fs.existsSync(target)) errors.push(`${relative} -> missing ${value}`);
  }
  for (const match of source.matchAll(/<script type="application\/ld\+json">([\s\S]*?)<\/script>/g)) {
    try { JSON.parse(match[1]); } catch (error) { errors.push(`${relative} -> invalid JSON-LD: ${error.message}`); }
  }
}

if (errors.length) {
  console.error(errors.join('\n'));
  process.exit(1);
}
console.log(`Validated ${html.length} HTML files: all local links/assets resolve and JSON-LD parses.`);

const seo = spawnSync(process.execPath, [path.join(import.meta.dirname, 'audit-seo.mjs')], { stdio: 'inherit' });
if (seo.status !== 0) process.exit(seo.status ?? 1);
