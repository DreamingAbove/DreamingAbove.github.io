#!/bin/zsh
set -euo pipefail

root="${0:A:h:h}"

download_app() {
  local slug="$1"
  local icon_url="$2"
  shift 2
  local target="$root/$slug/assets"
  mkdir -p "$target"
  curl -L "$icon_url" -o "$target/icon.jpg"
  local index=1
  local url
  for url in "$@"; do
    curl -L "$url" -o "$target/screenshot-$index.webp"
    index=$((index + 1))
  done
}

download_app revealedplus \
  "https://is1-ssl.mzstatic.com/image/thumb/Purple221/v4/dd/d1/8f/ddd18f74-5c14-083f-5595-e8b15e451c8f/AppIcon-0-1x_U007ephone-0-1-0-85-220-0.png/512x512bb.jpg" \
  "https://is1-ssl.mzstatic.com/image/thumb/PurpleSource211/v4/f0/57/1b/f0571b43-aee5-a399-5913-03b0f5a7214f/iOS_Phones__6.5-01.png/600x1300bb.webp" \
  "https://is1-ssl.mzstatic.com/image/thumb/PurpleSource211/v4/91/4a/b0/914ab084-c937-5134-b05b-fc629f919fb0/03.png/600x1300bb.webp" \
  "https://is1-ssl.mzstatic.com/image/thumb/PurpleSource221/v4/e1/f5/b1/e1f5b161-b69b-7a79-df73-c6d1014e703b/iOS_Phones__6.5-04.png/600x1300bb.webp" \
  "https://is1-ssl.mzstatic.com/image/thumb/PurpleSource221/v4/bc/0d/f3/bc0df3ac-b87e-a266-272e-3b4374a3f753/07.png/600x1300bb.webp" \
  "https://is1-ssl.mzstatic.com/image/thumb/PurpleSource211/v4/cb/78/1b/cb781bcc-9611-5686-e7d5-bbecd0ebab4d/08.png/600x1300bb.webp" \
  "https://is1-ssl.mzstatic.com/image/thumb/PurpleSource221/v4/74/e1/cc/74e1cc9c-0daf-e9ea-cd30-8cb16faff29e/10.png/600x1300bb.webp"

download_app songseed \
  "https://is1-ssl.mzstatic.com/image/thumb/Purple211/v4/94/89/d6/9489d645-ed8c-af2b-f93b-709003e0b17a/AppIcon-1x_U007ephone-0-1-85-220-0.png/512x512bb.jpg" \
  "https://is1-ssl.mzstatic.com/image/thumb/PurpleSource211/v4/89/b1/b0/89b1b05f-334e-16ee-a2a2-8d1d05200283/apple_-_English__U0028en-US_U0029_-_iPhones_6.5_-_01.png/600x1300bb.webp" \
  "https://is1-ssl.mzstatic.com/image/thumb/PurpleSource221/v4/3e/9d/57/3e9d57b2-ba40-d0db-9ff7-3e832ed249c2/02.png/600x1300bb.webp" \
  "https://is1-ssl.mzstatic.com/image/thumb/PurpleSource221/v4/59/7f/9b/597f9bed-fbf0-092d-cc7a-8ffb7f5223a4/03.png/600x1300bb.webp" \
  "https://is1-ssl.mzstatic.com/image/thumb/PurpleSource211/v4/2e/9d/49/2e9d49ab-b07c-e587-b5fa-130ffca9644d/04.png/600x1300bb.webp" \
  "https://is1-ssl.mzstatic.com/image/thumb/PurpleSource211/v4/43/d2/d4/43d2d435-2937-e3ff-9d60-545bb957fd23/05.png/600x1300bb.webp" \
  "https://is1-ssl.mzstatic.com/image/thumb/PurpleSource211/v4/42/4a/77/424a7765-4d20-0478-7e5e-0526f5146092/06.png/600x1300bb.webp"

download_app typetalk \
  "https://is1-ssl.mzstatic.com/image/thumb/Purple211/v4/fe/cd/b1/fecdb1c0-dadf-80b6-a5be-b0adc6b98460/AppIcon-0-1x_U007emarketing-0-8-0-85-220-0.png/512x512bb.jpg" \
  "https://is1-ssl.mzstatic.com/image/thumb/PurpleSource221/v4/c6/2f/aa/c62faa81-d65a-ffc9-13d4-e1208a46bda3/01.png/600x1300bb.webp" \
  "https://is1-ssl.mzstatic.com/image/thumb/PurpleSource211/v4/95/11/4c/95114c34-1f45-9be3-3065-3883532fea76/02.png/600x1300bb.webp" \
  "https://is1-ssl.mzstatic.com/image/thumb/PurpleSource211/v4/35/e8/a8/35e8a87e-377d-82ab-7f1e-d4f8ba60023e/03.png/600x1300bb.webp" \
  "https://is1-ssl.mzstatic.com/image/thumb/PurpleSource211/v4/09/a0/9b/09a09b76-ca76-aea7-4f12-4bdc5d1e5da7/04.png/600x1300bb.webp" \
  "https://is1-ssl.mzstatic.com/image/thumb/PurpleSource221/v4/70/ef/54/70ef5411-58c5-918e-798d-b3ddaa07e59c/05.png/600x1300bb.webp"

download_app catalystiq \
  "https://is1-ssl.mzstatic.com/image/thumb/Purple211/v4/ce/7f/2d/ce7f2d67-5f02-fe3c-edc3-328d70f80ff9/AppIcon-1x_U007ephone-0-1-85-220-0.png/512x512bb.jpg" \
  "https://is1-ssl.mzstatic.com/image/thumb/PurpleSource221/v4/ca/90/b3/ca90b376-6b52-dffb-cf57-b17e1094c693/01.png/600x1300bb.webp" \
  "https://is1-ssl.mzstatic.com/image/thumb/PurpleSource221/v4/26/ec/6d/26ec6de1-6077-66b5-5d64-184a6c7bd4a4/02.png/600x1300bb.webp" \
  "https://is1-ssl.mzstatic.com/image/thumb/PurpleSource211/v4/6f/46/2f/6f462f83-fa0e-b101-95f9-b9bdcbbf2599/03.png/600x1300bb.webp" \
  "https://is1-ssl.mzstatic.com/image/thumb/PurpleSource221/v4/cf/23/63/cf2363a3-fab9-9522-8c90-e39c69e191d7/04.png/600x1300bb.webp" \
  "https://is1-ssl.mzstatic.com/image/thumb/PurpleSource211/v4/f0/30/80/f030807a-a825-7566-cc77-50581cd1be90/05.png/600x1300bb.webp" \
  "https://is1-ssl.mzstatic.com/image/thumb/PurpleSource221/v4/29/3e/78/293e7819-e404-4fd1-8941-0c8b0b806da0/06.png/600x1300bb.webp"
