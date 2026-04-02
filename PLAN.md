# OEIS Sequence Reproducibility — Implementation Plan

## Phase 1 — Project Scaffolding [DONE]

- Git repository initialized
- Paclet structure: `PacletInfo.wl`, `Kernel/OEIS.wl`, `Kernel/OEISParser.wl`
- `Data/`, `Scripts/`, `Helpers/`, `Docs/` directories

## Phase 2 — Data Acquisition [DONE]

- Shallow clone of `github.com/oeis/oeisdata` into `vendor/oeisdata/`
- 393k `.seq` files available as raw data source
- jOEIS (Java OEIS implementations) cloned into `joeis/` as reference

## Phase 3 — `.seq` Parser [DONE]

- `Kernel/OEISParser.wl` — parses all OEIS field tags (`%I`, `%S/%T/%U`, `%N`, `%F`, `%t`, `%o`, etc.)
- WL code classifier: `Table`, `LinearRecurrence`, `RecurrenceTable`, `GeneratingFunction`, `PureFunction`, `DownValues`, `Other`, `Unparseable`
- `FormattedWLCode` stored as `HoldForm` expressions grouped by classification

## Phase 4 — Data Files & Build Pipeline [DONE]

- `Scripts/BuildData.wl` — batch ingestion of all 393k sequences
- One `.wl` Association file per sequence under `Data/A000/` through `Data/A393/`
- Rebuild preserves existing enrichment fields
- Data files git-ignored (too large for version control)

## Phase 5 — LLM Enrichment Pipeline [IN PROGRESS]

- `Scripts/LLMEnrich.wl` — batch enrichment via Cloud Code API
  - Models: Claude Sonnet 4.6 (best), Gemini Flash (fallback)
  - Generates `PureFunction` (as `HoldForm`), `LLMComment`, `SequenceClassification`
  - Strict mode (halt on failure) and lenient mode (skip failures)
- `Scripts/VerifyPureFunctions.wl` — evaluates PFs against stored sequence terms
- `Scripts/FindGaps.wl` + `TriageGaps.wl` — identify and categorize missing PFs
- `Scripts/FixEasyGaps.wl` — auto-fix common PF issues (0^0, offset, Return[])
- **Status**: ~860 sequences enriched, 552 PFs verified with 0 failures

## Phase 6 — Manual Research [IN PROGRESS]

- `Research/AXXXXXX/notes.md` — derivations for sequences without closed forms
- Workflow: fetch OEIS `/internal` endpoint → extract formulas → test → verify → save
- Common patterns documented: generating functions, Euler polynomials, product formulas

## Phase 7 — Dashboard [DONE]

- `Dashboard/server.py` — FastAPI + wolframclient web dashboard
- Directory-based pagination, per-directory stats, raw file viewer/editor
- EntityStore WXF export, auto-enrichment with live logs

## Phase 8 — Helper Functions [DONE]

- `Helpers/Helpers.wl` — shims for PARI/Maple builtins used in OEIS code
- Maps like `isprime` → `PrimeQ`, `sigma(n,k)` → `DivisorSigma[k,n]`, etc.

## Future Work

- EntityStore integration (`Entity["OEISSequence", "A000045"]` API)
- Bulk PF verification across all 393k sequences (not just A000)
- Cross-reference graph analysis
- Sequence similarity / search by PureFunction structure
