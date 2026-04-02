# OEIS Sequence Reproducibility — Agent Guide

## What This Project Does

Wolfram Language paclet that parses all 393k OEIS sequences from raw `.seq` files into structured `.wl` Associations, then enriches them with verified `PureFunction` definitions via LLM code generation.

## Key Paths

- `Kernel/OEISParser.wl` — parser and WL code classifier
- `Kernel/Helpers.wl` — PARI/Maple shims (QFBClassNo, Core, SumDigits, HammingWeight)
- `Scripts/LLMEnrich.wl` — LLM enrichment pipeline (via `LLMSynthesize`)
- `Scripts/VerifyPureFunctions.wl` — PF verification against stored sequences
- `Scripts/BuildData.wl` — batch `.seq` → `.wl` ingestion (`--export-diff` / `--apply-diff`)
- `Scripts/Setup.sh` — one-step clone + build + apply diffs
- `Scripts/FindGaps.wl` / `TriageGaps.wl` — find and categorize missing PFs
- `Diff/A000/AXXXXXX.wl` — enrichment fields as plain Associations (committed)
- `Data/A000/AXXXXXX.wl` — per-sequence data files (git-ignored, rebuilt from raw + diffs)
- `vendor/oeisdata/seq/` — raw `.seq` source files (git-ignored)
- `Docs/SeqFormat.md` — OEIS format reference + enriched data format
- `skills/ENRICH.md` — enrichment & research workflow guide

## Enriched Data Format

Each `.wl` file is a single Association with keys: `ID`, `Name`, `Offset`, `Sequence`, `Keywords`, `MathematicaCode`, `FormattedWLCode`, `PureFunction`, `LLMComment`, `SequenceClassification`, and raw fields (`Comments`, `Formulae`, `CrossReferences`, etc.).

`PureFunction` is stored as `HoldForm[Function[n, ...]]` — use `ReleaseHold` to evaluate.

## Workflows

See `skills/ENRICH.md` for enrichment pipeline, research workflow, helper function reference, and common pitfalls.

## Common Tasks

- **Enrich more sequences**: `wolframscript -f Scripts/LLMEnrich.wl Data <startIndex>`
- **Verify PureFunctions**: `wolframscript -f Scripts/VerifyPureFunctions.wl`
- **Rebuild from raw + diffs**: `wolframscript -f Scripts/BuildData.wl --apply-diff`
- **Export diffs after enriching**: `wolframscript -f Scripts/BuildData.wl --export-diff`
- **Full setup from scratch**: `bash Scripts/Setup.sh`
- **Find gaps**: `wolframscript -f Scripts/FindGaps.wl`
