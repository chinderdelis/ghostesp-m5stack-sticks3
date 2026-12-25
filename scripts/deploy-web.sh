#!/usr/bin/env bash
# Publish the web flasher on Cloudflare Pages with the images in dist/.
# dist/ comes from scripts/build.sh, or holds the files downloaded from a release.
# Publishing needs wrangler, already logged in to the Cloudflare account. --force keeps
# wrangler on Pages; without it recent versions deploy a Worker instead.
# With --prepare the images are only copied, to test the page locally.
set -euo pipefail
cd "$(dirname "$0")/.."
(cd dist && sha256sum -c SHA256SUMS)
for f in Ghost_ESP_IDF_FULL.bin bootloader.bin partitions.bin ota_data_initial.bin firmware.bin; do
    cp "dist/$f" web/firmware/
done
if [ "${1:-}" = "--prepare" ]; then
    echo "Images copied. Test with: python3 -m http.server -d web 8080"
    exit 0
fi
wrangler pages deploy web --project-name ghostesp-m5stack-sticks3 --branch main --commit-dirty=true --force
