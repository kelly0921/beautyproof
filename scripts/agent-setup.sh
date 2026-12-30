#!/usr/bin/env bash
# Frozen dependency install. Needs no credentials and writes no environment file.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."

node -e 'if (Number(process.versions.node.split(".")[0]) < 22) { console.error(`Node 22+ is needed by the locked Wrangler; found ${process.version}.`); process.exit(1); }'
echo "node $(node -v), npm $(npm -v)"
npm ci --no-audit --no-fund
