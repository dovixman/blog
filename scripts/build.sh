#!/usr/bin/env bash
# Builds the site into ./dist: the static home page at the root and the blog
# under /blog/.
set -euo pipefail
cd "$(dirname "$0")/.."

rm -rf dist
cp -r home dist

echo "==> Building blog"
(cd blog && npm ci --no-audit --no-fund && npm run build)
cp -r blog/dist dist/blog
