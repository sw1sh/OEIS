---
description: OEIS data enrichment and maintenance — build, enrich, review failures, improve parser
---

# OEIS Enrichment Workflow

## Quick Commands
Run all from the OEIS project root:

```bash
# Bulk LLM enrichment (strict mode, stops on first failure)
wolframscript -f Scripts/LLMEnrich.wl Data <startIndex>

# Verify all PureFunctions against stored sequence data
wolframscript -f Scripts/VerifyPureFunctions.wl

# Find sequences with Missing PureFunctions
wolframscript -f Scripts/FindGaps.wl

# Triage Missing sequences by difficulty (with code vs no code)
wolframscript -f Scripts/TriageGaps.wl
```

## Enrichment Pipeline

### 1. Bulk LLM Enrichment
Uses `Scripts/LLMEnrich.wl` with Cloud Code API. Configure model in the script:
- **Best model**: `claude-sonnet-4-6` (0 parse failures, excellent structured output)
- **Fallback**: `gemini-3-flash` (higher failure rate but always available)
- Also available: `claude-opus-4-6-thinking`, `gemini-2.5-flash`

```bash
# Resume enrichment from where it left off
wolframscript -f Scripts/LLMEnrich.wl Data <nextIndex>

# After each run, verify
wolframscript -f Scripts/VerifyPureFunctions.wl
```

### 2. Fix Failures
When enrichment stops on a sequence:
1. Check if it's a **UTF-8 encoding issue** (common with Claude) — mark Missing and continue
2. Check if it's a **parse failure** — review output, fix formatter
3. Check if it's a **formula error** — research the sequence (see `/research`)

### 3. Fix Broken PureFunctions
After verification, fix failing PFs using `Scripts/FixEasyGaps.wl`.
Common issues:
- **0^0 = Indeterminate**: Add `If[n==0, 1, ...]`
- **Return[] in PF**: Rewrite without Return
- **Wrong offset**: Check `d["Offset"][[1]]` and adjust formula
- **Wrong scaling**: Check e.g.f. vs o.g.f. (multiply by `n!`)

### 4. Research Gaps
For sequences with `Missing["NotAvailable"]` PureFunctions, use the `/research` workflow.

### 5. Commit
```bash
git add -f Data/ Scripts/ Research/ .agents/workflows/
git commit -m "description of changes"
```

## Data Format
Each `Data/A000/AXXXXXX.wl` file is a Wolfram Association with keys:
- `ID`, `Name`, `Offset`, `Sequence`, `MathematicaCode`
- `PureFunction` — `Function[n, ...]` or `Missing["NotAvailable"]`
- `LLMComment` — description of formula/approach
- `SequenceClassification` — `NumberTheoretic`, `Combinatorial`, `Analytic`, etc.

To save formatted data files:
```wolfram
str = ToString[assoc, InputForm];
str = StringReplace[str, {"<|" -> "<|\n ", ", \"" -> ",\n \"", "|>" -> "\n|>"}];
Export[file, str, "Text"];
```
