# OEIS Sequence Reproducibility — Agent Guide

## What This Project Does

Wolfram Language paclet that parses all 393k OEIS sequences from raw `.seq` files into structured `.wl` Associations, then enriches them with verified `PureFunction` definitions via LLM code generation.

## Key Paths

- `Kernel/OEISParser.wl` — parser and WL code classifier
- `Scripts/LLMEnrich.wl` — LLM enrichment pipeline (Cloud Code API)
- `Scripts/VerifyPureFunctions.wl` — PF verification against stored sequences
- `Scripts/BuildData.wl` — batch `.seq` → `.wl` ingestion (preserves enrichment)
- `Scripts/FindGaps.wl` / `TriageGaps.wl` — find and categorize missing PFs
- `Helpers/Helpers.wl` — shims for PARI/Maple builtins used in OEIS code
- `Data/A000/AXXXXXX.wl` — per-sequence data files (git-ignored, 393k total)
- `vendor/oeisdata/seq/` — raw `.seq` source files (git-ignored)
- `Docs/SeqFormat.md` — OEIS format reference + enriched data format

## Enriched Data Format

Each `.wl` file is a single Association with keys: `ID`, `Name`, `Offset`, `Sequence`, `Keywords`, `MathematicaCode`, `FormattedWLCode`, `PureFunction`, `LLMComment`, `SequenceClassification`, and raw fields (`Comments`, `Formulae`, `CrossReferences`, etc.).

`PureFunction` is stored as `HoldForm[Function[n, ...]]` — use `ReleaseHold` to evaluate.

## Workflows

See `.agents/workflows/enrich.md` for enrichment pipeline details.
See `.agents/workflows/research.md` for manual sequence research workflow.

## Common Tasks

- **Enrich more sequences**: `wolframscript -f Scripts/LLMEnrich.wl Data <startIndex>`
- **Verify PureFunctions**: `wolframscript -f Scripts/VerifyPureFunctions.wl`
- **Rebuild from raw data**: `wolframscript -f Scripts/BuildData.wl vendor/oeisdata/seq Data`
- **Find gaps**: `wolframscript -f Scripts/FindGaps.wl`
