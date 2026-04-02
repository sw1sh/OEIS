# OEIS Sequence Reproducibility

A Wolfram Language paclet that ingests the full [OEIS](https://oeis.org/) dataset (393k+ sequences), parses it into structured data files, and enriches them with verified, reproducible Wolfram Language `PureFunction` definitions via LLM-assisted code generation.

## Status

- **393,452** sequences parsed from raw `.seq` files into structured `.wl` Associations
- **~860** sequences enriched with LLM-generated `PureFunction`, `LLMComment`, and `SequenceClassification`
- **552** PureFunctions verified against stored sequence data with 0 failures
- Enrichment ongoing via `Scripts/LLMEnrich.wl` (Claude Sonnet 4.6 / Gemini Flash)

## Project Structure

```
OEIS/
├── PacletInfo.wl                # Paclet manifest
├── Kernel/
│   ├── OEIS.wl                  # Main package (public API)
│   └── OEISParser.wl            # .seq file parser + WL code classifier
├── Data/                        # Per-sequence .wl files (393k, git-ignored)
│   ├── A000/A000045.wl          # One Association per sequence
│   ├── A001/ ... A393/
├── Scripts/
│   ├── BuildData.wl             # Batch ingestion: .seq → .wl
│   ├── LLMEnrich.wl             # LLM enrichment (PureFunction, comments)
│   ├── EnrichSequences.wl       # Local enrichment (FormattedWLCode)
│   ├── VerifyPureFunctions.wl   # Verify PFs against stored sequences
│   ├── VerifySequences.wl       # Sequence-level verification
│   ├── FindGaps.wl              # List sequences missing PureFunctions
│   ├── TriageGaps.wl            # Categorize gaps by difficulty
│   ├── FixEasyGaps.wl           # Auto-fix common PF issues
│   ├── GenerateReport.wl        # Cloud-deployed enrichment report
│   └── ReparseIdentification.wl # Re-parse %I fields
├── Helpers/
│   └── Helpers.wl               # Shims for PARI/Maple builtins
├── Dashboard/                   # FastAPI web dashboard + wolframclient
│   ├── server.py
│   └── public/
├── Research/                    # Manual sequence research (notes, derivations)
│   ├── A000057/ A000121/ ...
├── Docs/
│   └── SeqFormat.md             # OEIS internal format + enriched format reference
├── joeis/                       # jOEIS: 150k+ Java OEIS implementations (reference)
└── vendor/
    └── oeisdata/                # Raw .seq files from github.com/oeis/oeisdata
```

## Quick Start

```wl
(* Load the paclet *)
PacletDirectoryLoad["/path/to/OEIS"];
Needs["OEIS`"];

(* Load a parsed+enriched sequence *)
data = Get["Data/A000/A000045.wl"]
data["Name"]             (* "Fibonacci numbers" *)
data["Sequence"]         (* {0, 1, 1, 2, 3, 5, 8, 13, 21, 34, ...} *)
data["PureFunction"]     (* Function[n, Fibonacci[n]] *)
data["LLMComment"]       (* "Uses built-in Fibonacci function" *)
data["FormattedWLCode"]  (* Classified HoldForm code blocks *)
```

## Pipeline

1. **Parse**: `BuildData.wl` reads raw `.seq` files → structured `.wl` Associations
2. **Classify**: `OEISParser.wl` classifies WL code into `Table`, `LinearRecurrence`, `GeneratingFunction`, `PureFunction`, `DownValues`, etc.
3. **Enrich**: `LLMEnrich.wl` generates `PureFunction`, `LLMComment`, `SequenceClassification` via Cloud Code API
4. **Verify**: `VerifyPureFunctions.wl` evaluates each PF and checks against stored sequence terms
5. **Research**: Manual derivation for sequences lacking closed forms (see `Research/`)

## Data Sources

| Source | URL | Content |
|--------|-----|---------|
| oeisdata | [github.com/oeis/oeisdata](https://github.com/oeis/oeisdata) | 393k `.seq` files in OEIS internal format |
| jOEIS | [github.com/archmageirvine/joeis](https://github.com/archmageirvine/joeis) | 150k+ Java implementations (reference) |
| stripped.gz | [oeis.org/stripped.gz](https://oeis.org/stripped.gz) | Sequence terms only |
| names.gz | [oeis.org/names.gz](https://oeis.org/names.gz) | Sequence names only |

## License

OEIS data: [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) (© OEIS Foundation)
