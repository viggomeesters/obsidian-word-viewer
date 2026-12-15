#!/bin/sh
# The one local check for this repository: run it before every push and release.
# Shared Obsidian plugin checks first (npm ci, build, tests, lint, bundle and
# privacy scans), then the type check the build skips and this repository's
# own community submission check.
set -eu
cd "$(dirname "$0")/.."
sh scripts/check-obsidian.sh "$@"
echo "==> Type check"
npx tsc --noEmit
echo "==> Community submission check"
node scripts/community-check.mjs
echo "All checks passed."
