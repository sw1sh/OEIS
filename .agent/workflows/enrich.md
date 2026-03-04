---
description: OEIS data enrichment and maintenance — build, enrich, review failures, improve parser
---

# OEIS Data Enrichment & Maintenance

## Overview

The enrichment pipeline converts raw OEIS `.seq` files into structured `.wl` Associations with classified code (`FormattedWLCode`) and LLM-generated fields (`PureFunction`, `LLMComment`, `SequenceClassification`).

## Project Layout

- `vendor/oeisdata/seq/` — raw OEIS `.seq` files (git submodule)
- `Data/A000/A000nnn.wl` — enriched WL data files (not git-tracked, large)
- `Kernel/OEISParser.wl` — parser: `ParseOEISSeqFile`, `ParseFormattedWLCode`, `classifyHeld`
- `Scripts/BuildData.wl` — rebuild Data/ from seq files (preserves enrichment)
- `Scripts/LLMEnrich.wl` — batch LLM enrichment via AG Cloud Code API (Gemini Flash)
- `Scripts/GenerateReport.wl` — cloud-deployed enrichment status report

## Workflows

### 1. Rebuild Data (preserves enrichment)

Rebuilds `.wl` files from raw `.seq` data. Existing `PureFunction`, `LLMComment`, `SequenceClassification` fields are preserved.

```bash
# Rebuild first 1000
wolframscript -f Scripts/BuildData.wl vendor/oeisdata/seq Data 1000

# Rebuild all
wolframscript -f Scripts/BuildData.wl vendor/oeisdata/seq Data
```

### 2. Enrich Sequences (LLM batch)

Runs Gemini Flash to generate `PureFunction` (as `HoldForm`), `LLMComment`, `SequenceClassification` for each sequence. Skips already-enriched sequences automatically.

```bash
# Strict mode (default) — stops at first failure for review
// turbo
wolframscript -f Scripts/LLMEnrich.wl Data/

# Resume from index N after fixing a failure
// turbo
wolframscript -f Scripts/LLMEnrich.wl Data/ N

# Lenient mode — skip failures, enrich everything possible
// turbo
wolframscript -f Scripts/LLMEnrich.wl Data/ 1 --lenient
```

**Strict mode** is for incremental quality: run → halt on failure → review failure → fix parser or manually enrich → resume.

**Lenient mode** is for bulk churning: skip failures, collect all easy wins. Use when you want unattended operation.

### 3. Review and Fix Failures

When enrichment fails, check the failure type:

**Parse failure** (LLM returns valid code but parser can't extract it):
- Look at the "Last response" in the output — if you see `<|"PureFunction" -> ...` but `ToExpression` fails, improve the parser in `LLMEnrich.wl`
- Common cause: `#` and `&` in PureFunction strings (`EulerPhi[#] &`) confuse `ToExpression`

**Unparseable code** (parser can't classify WL code from `.seq`):
- Look at the raw code in `OEISParser.wl`'s `classifyHeld` patterns
- Add new classification patterns or fix `CleanCodeString`

**API errors** (500, 401, 429):
- 401: AG auth token expired, restart Antigravity
- 429: Rate limited, script auto-waits 30s
- 500: Model unavailable, check endpoint

**Manual enrichment** (complex sequences with no closed form):
- Edit `Data/A000/A000nnn.wl` directly
- Add `"PureFunction" -> HoldForm[Function[n, ...]]`
- Add `"LLMComment" -> "description..."`
- Add `"SequenceClassification" -> "NumberTheoretic"` (or Arithmetic, Combinatorial, Algebraic, Analytic, Recursive, Other)

### 4. Improve Parser

Classification categories in `OEISParser.wl`:
- `Table` — `Table[...]`
- `LinearRecurrence` — `LinearRecurrence[...]`
- `RecurrenceTable` — `RecurrenceTable[...]`  
- `GeneratingFunction` — `CoefficientList`, `Series`, `SeriesCoefficient`
- `PureFunction` — `Function[...]`, `# ... &`
- `DownValues` — `a[n_] := ...`
- `Other` — recognized but uncategorized
- `Unparseable` — code that failed `ToExpression` with `HoldForm`

To add a new category, add a `classifyHeld[HoldForm[pattern]] := "CategoryName"` rule and a fallback string match in `classifyCode`.

### 5. Check Enrichment Status

```bash
# Count enriched vs total in Data/
grep -rl "PureFunction" Data/A000/ | wc -l
ls Data/A000/*.wl | wc -l

# List unenriched sequences
grep -rL "PureFunction" Data/A000/ | xargs -I{} basename {} .wl | sort
```

### 6. Generate Cloud Report

```bash
wolframscript -f Scripts/GenerateReport.wl Data/
```

## Key Design Decisions

- **PureFunction as HoldForm** — stored as `HoldForm[Function[n, ...]]` not as string, prevents accidental evaluation
- **DownValues** (not "Memoized") — WL-standard name for `a[n_] := ...` pattern definitions
- **Enrichment preserved on rebuild** — `BuildData.wl` reads existing `.wl` before overwriting, carries forward LLM fields
- **Project discovery** — LLMEnrich auto-discovers AG project ID via `loadCodeAssist`
- **Dual endpoint fallback** — tries `daily-cloudcode-pa` then `cloudcode-pa`
