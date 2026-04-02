#!/usr/bin/env bash
# Setup.sh — Initialize submodules, build raw Data/, and apply enrichment diffs.
# Usage: bash Scripts/Setup.sh
#
# Steps:
#   1. Init and update git submodules (oeisdata sparse checkout: seq/ only)
#   2. Run BuildData.wl to parse all .seq files into Data/
#   3. Apply stored enrichment diffs from Diff/

set -euo pipefail
cd "$(dirname "$0")/.."
ROOT=$(pwd)

echo "=== OEIS Setup ==="

# --- 1. Initialize submodules ---
if [ -d oeisdata/seq ]; then
  echo "oeisdata already populated, skipping."
else
  echo "Initializing submodules..."
  git submodule init
  # joeis: normal shallow clone
  git submodule update --depth 1 joeis
  # oeisdata: shallow + sparse (seq/ only to save space)
  git clone --depth 1 --filter=blob:none --sparse \
    https://github.com/oeis/oeisdata.git oeisdata.tmp
  cd oeisdata.tmp
  git sparse-checkout set seq
  cd "$ROOT"
  # Move contents into the submodule path
  rm -rf oeisdata
  mv oeisdata.tmp oeisdata
  echo "Done. $(find oeisdata/seq -name '*.seq' | wc -l | tr -d ' ') .seq files."
fi

# --- 2. Build raw data ---
echo ""
echo "Building Data/ from raw .seq files..."
wolframscript -f Scripts/BuildData.wl oeisdata/seq Data --apply-diff

echo ""
echo "=== Setup complete ==="
echo "Data/ rebuilt with enrichment diffs applied."
