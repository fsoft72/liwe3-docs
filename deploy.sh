#!/bin/bash
# Build the documentation and publish it on Cloudflare (Workers static assets).
# Requires `uv`, `pnpm` and a `cf auth login` session.

set -euo pipefail
cd "$(dirname "$0")"

[ -d .venv ] || uv venv .venv
VIRTUAL_ENV=.venv uv pip install -q -r requirements.txt
pnpm install

upd=$(date "+%Y-%m-%d %H:%M:%S")
sed -i "s/Last update.*/Last update: $upd/" overrides/partials/copyright.html

rm -rf site
.venv/bin/mkdocs build
pnpm exec cf deploy site
rm -rf site
