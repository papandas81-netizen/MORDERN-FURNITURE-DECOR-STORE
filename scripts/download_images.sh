#!/usr/bin/env bash
set -euo pipefail

mkdir -p assets/images

declare -A images

images[styling-desk-1600x900.jpg]="https://picsum.photos/seed/styling-desk/1600/900"
images[serene-bedroom-1600x900.jpg]="https://picsum.photos/seed/serene-bedroom/1600/900"
images[living-soft-1600x900.jpg]="https://picsum.photos/seed/living-soft/1600/900"
images[linen-suite-1600x900.jpg]="https://picsum.photos/seed/linen-suite/1600/900"
images[neutral-lounge-1600x900.jpg]="https://picsum.photos/seed/neutral-lounge/1600/900"
images[soft-curtains-1600x900.jpg]="https://picsum.photos/seed/soft-curtains/1600/900"
images[scandi-dining-1600x900.jpg]="https://picsum.photos/seed/scandi-dining/1600/900"

images[cushion-styled-800x1000.jpg]="https://picsum.photos/seed/cushion-styled/800/1000"
images[living-room-800x1000.jpg]="https://picsum.photos/seed/living-room/800/1000"
images[accessories-living-800x1000.jpg]="https://picsum.photos/seed/accessories-living/800/1000"
images[kids-room-800x1000.jpg]="https://picsum.photos/seed/kids-room/800/1000"
images[bedding-gold-800x1000.jpg]="https://picsum.photos/seed/bedding-gold/800/1000"
images[spa-bath-800x1000.jpg]="https://picsum.photos/seed/spa-bath/800/1000"
images[dining-room-800x1000.jpg]="https://picsum.photos/seed/dining-room/800/1000"

images[yuuga-suite-1100x1000.jpg]="https://picsum.photos/seed/yuuga-suite/1100/1000"
images[eliza-700x520.jpg]="https://picsum.photos/seed/eliza/700/520"
images[dewdrop-700x520.jpg]="https://picsum.photos/seed/dewdrop/700/520"
images[waverest-700x520.jpg]="https://picsum.photos/seed/waverest/700/520"
images[royalgrey-700x520.jpg]="https://picsum.photos/seed/royalgrey/700/520"

images[unsplash-1.jpg]="https://images.unsplash.com/photo-1505693416388-ac5ce068fe85?auto=format&fit=crop&w=900&q=80"
images[unsplash-2.jpg]="https://images.unsplash.com/photo-1505691938895-1758d7feb511?auto=format&fit=crop&w=1000&q=80"
images[unsplash-3.jpg]="https://images.unsplash.com/photo-1524758631624-e2822e304c36?auto=format&fit=crop&w=900&q=80"
images[unsplash-4.jpg]="https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?auto=format&fit=crop&w=900&q=80"
images[unsplash-5.jpg]="https://images.unsplash.com/photo-1505691938895-1758d7feb511?auto=format&fit=crop&w=900&q=80&sat=-20"

echo "Downloading ${#images[@]} images to assets/images..."
for name in "${!images[@]}"; do
  url=${images[$name]}
  out="assets/images/$name"
  if [ -f "$out" ]; then
    echo "- $name (exists, skipping)"
    continue
  fi
  echo "- $name"
  tries=0
  success=0
  while [ $tries -lt 3 ]; do
    tries=$((tries + 1))
    if command -v curl >/dev/null 2>&1; then
      if curl -fL "$url" -o "$out"; then
        success=1
        break
      fi
    elif command -v wget >/dev/null 2>&1; then
      if wget -q -O "$out" "$url"; then
        success=1
        break
      fi
    else
      echo "Neither curl nor wget is available. Cannot download $url" >&2
      exit 1
    fi
    echo "  retry $tries/3..."
    sleep 1
  done
  if [ $success -ne 1 ]; then
    echo "  failed to download $url after 3 attempts, skipping." >&2
  fi
done

echo "Done."
