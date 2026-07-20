#!/usr/bin/env bash
# Builds the exampleSite demo hosted on Vercel.
set -euo pipefail

hugo_version=0.164.0
tmp_dir=$(mktemp -d)
trap 'rm -rf "$tmp_dir"' EXIT

curl -fsSL -o "$tmp_dir/hugo.tar.gz" \
  "https://github.com/gohugoio/hugo/releases/download/v${hugo_version}/hugo_${hugo_version}_linux-amd64.tar.gz"
tar -xzf "$tmp_dir/hugo.tar.gz" -C "$tmp_dir"

make css
HUGO_BASEURL="${HUGO_BASEURL:-https://${VERCEL_URL:?Enable access to System Environment Variables}}" \
  "$tmp_dir/hugo" --source exampleSite --themesDir "$(dirname "$PWD")" \
  --theme "$(basename "$PWD")" --gc --minify
