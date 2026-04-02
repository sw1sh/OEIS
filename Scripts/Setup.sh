#!/usr/bin/env bash
# Setup.sh — Clone vendor data, build raw Data/, and apply enrichment diffs.
# Usage: bash Scripts/Setup.sh
#
# Steps:
#   1. Clone oeisdata into vendor/ (shallow, sparse — seq/ files only)
#   2. Run BuildData.wl to parse all .seq files into Data/
#   3. Apply stored DiffObjects from Diff/ to reconstruct enriched files

set -euo pipefail
cd "$(dirname "$0")/.."
ROOT=$(pwd)

echo "=== OEIS Setup ==="

# --- 1. Clone oeisdata ---
if [ -d vendor/oeisdata/seq ]; then
  echo "vendor/oeisdata already exists, skipping clone."
else
  echo "Cloning oeisdata (sparse, seq/ only)..."
  git clone --depth 1 --filter=blob:none --sparse \
    https://github.com/oeis/oeisdata vendor/oeisdata
  cd vendor/oeisdata
  git sparse-checkout set seq
  cd "$ROOT"
  echo "Done. $(find vendor/oeisdata/seq -name '*.seq' | wc -l | tr -d ' ') .seq files."
fi

# --- 2. Build raw data ---
echo ""
echo "Building Data/ from raw .seq files..."
wolframscript -f Scripts/BuildData.wl vendor/oeisdata/seq Data --apply-diff

echo ""
echo "=== Setup complete ==="
echo "Data/ rebuilt with enrichment diffs applied."
