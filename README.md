# OEIS Sequence Reproducibility

A Wolfram Language paclet that ingests the full [OEIS](https://oeis.org/) dataset (393k+ sequences), parses it into structured data files, and enriches them with verified, reproducible Wolfram Language `PureFunction` definitions via LLM-assisted code generation.

## Status

- **393,452** sequences parsed from raw `.seq` files into structured `.wl` Associations
- **~860** sequences enriched with LLM-generated `PureFunction`, `LLMComment`, and `SequenceClassification`
- **552** PureFunctions verified against stored sequence data with 0 failures
- Enrichment ongoing via `Scripts/LLMEnrich.wl` (any LLM via Wolfram `LLMSynthesize`)

## Project Structure

```
OEIS/
├── PacletInfo.wl                # Paclet manifest
├── Kernel/
│   ├── OEIS.wl                  # Main package (public API)
│   ├── OEISParser.wl            # .seq file parser + WL code classifier
│   └── Helpers.wl               # PARI/Maple shims (QFBClassNo, Core, etc.)
├── Data/                        # Per-sequence .wl files (393k, git-ignored, rebuilt)
│   ├── A000/A000045.wl          # One Association per sequence
│   ├── A001/ ... A393/
├── Diff/                        # Enrichment fields (PureFunction, etc.) — committed
│   └── A000/A000045.wl          # Plain Association with enrichment data
├── Scripts/
│   ├── Setup.sh                 # One-step: clone oeisdata + build + apply diffs
│   ├── BuildData.wl             # Batch ingestion: .seq → .wl (--export-diff / --apply-diff)
│   ├── LLMEnrich.wl             # LLM enrichment (PureFunction, comments)
│   ├── EnrichSequences.wl       # Local enrichment (FormattedWLCode)
│   ├── VerifyPureFunctions.wl   # Verify PFs against stored sequences
│   ├── VerifySequences.wl       # Sequence-level verification
│   ├── FindGaps.wl              # List sequences missing PureFunctions
│   ├── TriageGaps.wl            # Categorize gaps by difficulty
│   ├── FixEasyGaps.wl           # Auto-fix common PF issues
│   ├── GenerateReport.wl        # Cloud-deployed enrichment report
│   └── ReparseIdentification.wl # Re-parse %I fields
├── skills/
│   └── ENRICH.md                # Enrichment & research workflow guide
├── Dashboard/                   # FastAPI web dashboard + wolframclient
│   ├── server.py
│   └── public/
├── Research/                    # Manual sequence research (notes, derivations)
│   ├── A000057/ A000121/ ...
├── Docs/
│   └── SeqFormat.md             # OEIS internal format + enriched format reference
├── joeis/                       # jOEIS: 150k+ Java OEIS implementations (submodule)
└── oeisdata/                    # Raw .seq files from github.com/oeis/oeisdata (submodule)
```

## Quick Start

```bash
git clone <this-repo> && cd OEIS
bash Scripts/Setup.sh    # clones oeisdata, builds Data/, applies enrichment diffs
```

`Setup.sh` does three things:
1. Initializes submodules — shallow-clones [oeisdata](https://github.com/oeis/oeisdata) (sparse, `seq/` only) and [joeis](https://github.com/archmageirvine/joeis)
2. Runs `BuildData.wl` to parse all 393k `.seq` files into `Data/`
3. Merges stored enrichment fields from `Diff/` into the built data

```wl
(* Then in Wolfram Language *)
data = Get["Data/A000/A000045.wl"]
data["Name"]             (* "Fibonacci numbers" *)
data["Sequence"]         (* {0, 1, 1, 2, 3, 5, 8, 13, 21, 34, ...} *)
data["PureFunction"]     (* Function[n, Fibonacci[n]] *)
data["LLMComment"]       (* "Uses built-in Fibonacci function" *)
data["FormattedWLCode"]  (* Classified HoldForm code blocks *)
```

### Enrichment storage

`Data/` is git-ignored (1.5 GB, 393k files). Only `Diff/` is committed — plain Associations containing just the enrichment fields (`PureFunction`, `LLMComment`, `SequenceClassification`).

```wl
(* Diff/A000/A000045.wl *)
<|
 "PureFunction" -> Function[n, Fibonacci[n]],
 "LLMComment" -> "Uses built-in Fibonacci function.",
 "SequenceClassification" -> "Recursive"
|>
```

```bash
# After enriching sequences, export enrichment fields:
wolframscript -f Scripts/BuildData.wl --export-diff

# To reconstruct enriched Data/ from scratch:
wolframscript -f Scripts/BuildData.wl --apply-diff
```

## Dashboard

A web dashboard for browsing, enriching, and verifying sequences interactively.

![Dashboard sequence list](Docs/screenshots/dashboard-list.png)

The sidebar shows all sequences with color-coded status indicators and filtering by enrichment state. Global stats (total, verified, missing PF) update in real time.

![Dashboard detail view](Docs/screenshots/dashboard-detail.png)

Selecting a sequence shows its terms, PureFunction, verification status, and LLM comment. Tabs provide a raw `.wl` editor, field inspector, batch auto-enrichment via LLM, and batch auto-verification.

```bash
cd Dashboard
uv sync            # install dependencies
uv run uvicorn server:app   # starts at http://localhost:8000
```

Requires a local Wolfram kernel (auto-detected) for indexing, verification, and LLM calls.

## Enrichment

Enrichment generates a `PureFunction` (a standalone `Function[n, ...]` that computes `a(n)`), an `LLMComment`, and a `SequenceClassification` for each sequence. There are two ways to run it:

### Via Dashboard (interactive)

1. Start the dashboard (`cd Dashboard && uv run uvicorn server:app`)
2. Select a sequence and click the **Auto-Enrich** tab, or click a single sequence's enrich button in the **Editor** tab
3. The dashboard calls `LLMSynthesize` through the Wolfram kernel, which routes to whichever LLM provider is configured

### Via CLI (batch)

```bash
wolframscript -f Scripts/LLMEnrich.wl Data 1                          # enrich from index 1
wolframscript -f Scripts/LLMEnrich.wl Data 500 --lenient               # skip failures
wolframscript -f Scripts/LLMEnrich.wl Data 1 --model '{"Anthropic","claude-sonnet-4-20250514"}'
```

`LLMEnrich.wl` uses Wolfram's `LLMSynthesize`, which routes to whichever LLM provider is configured. Pass `--model` to override (default: `Automatic`).

### LLM provider configuration

**Dashboard** — uses Wolfram's `LLMSynthesize`, which supports any provider that Wolfram Language can talk to. The model is configured in the Prompt panel (click **Prompt** in the header bar). Set the model as a WL spec:

| Provider | Model spec |
|----------|-----------|
| Anthropic | `{"Anthropic", "claude-sonnet-4-20250514"}` |
| OpenAI | `{"OpenAI", "gpt-4o"}` |
| Google | `{"Google", "gemini-2.5-flash"}` |
| Default | `Automatic` (uses Wolfram's default) |

For third-party providers, configure API keys via Wolfram's `ServiceConnect` before starting the dashboard:

```wl
(* Run once in a Wolfram session to store credentials *)
ServiceConnect["OpenAI"]        (* prompts for API key *)
ServiceConnect["Anthropic"]     (* prompts for API key *)
```

Or set environment variables before launching:

```bash
export OPENAI_API_KEY="sk-..."
export ANTHROPIC_API_KEY="sk-ant-..."
```

**CLI (`LLMEnrich.wl`)** — also uses `LLMSynthesize`. Pass `--model '{"Anthropic","claude-sonnet-4-20250514"}'` or any WL model spec. Defaults to `Automatic`.

### Prompt customization

The enrichment prompt has two parts, both editable in the dashboard's **Prompt** panel:

- **System prompt** — instructs the LLM to output a raw WL Association with `PureFunction`, `LLMComment`, and `Classification` keys
- **Enrichment template** — the per-sequence prompt with `{{ID}}`, `{{Name}}`, `{{Sequence}}`, `{{Formulae}}`, `{{MathematicaCode}}`, `{{OtherCode}}`, and other placeholders filled from the sequence data

Prompts are saved to `Dashboard/prompt.json` and persist across restarts.

### Via coding agent (manual)

For sequences that automated enrichment can't handle, use an LLM coding agent (Claude Code, Cursor, etc.):

1. Read the sequence data file and the OEIS `/internal` page for raw formulas
2. Write and test a `Function[n, ...]` against the stored terms
3. Save the enrichment to `Diff/A000/AXXXXXX.wl` as a plain Association

See [skills/ENRICH.md](skills/ENRICH.md) for the full workflow, formula patterns, and common pitfalls.

### Helpers

`Kernel/Helpers.wl` provides non-trivial PARI/Maple shims with no direct WL built-in equivalent: `QFBClassNo` (quadratic form class number), `Core` (squarefree core), `SumDigits` (digit sum with base arg), `HammingWeight` (popcount). These are auto-loaded by the Dashboard and verification scripts. Standard PARI functions (`isprime`, `sigma`, `eulerphi`, etc.) map directly to WL built-ins — see the table in [skills/ENRICH.md](skills/ENRICH.md).

### Research

The `Research/` directory contains manual derivations for sequences that lack closed forms. Each subdirectory (e.g. `Research/A000191/`) has a `notes.md` with the mathematical context, verified formula, and verification results. Use `Scripts/FindGaps.wl` and `Scripts/TriageGaps.wl` to identify candidates.

### Verification

After enrichment, verify that PureFunctions produce correct terms:

```bash
wolframscript -f Scripts/VerifyPureFunctions.wl       # batch verify all
```

Or use the dashboard's **Auto-Verify** tab for interactive batch verification with live logs.

## Pipeline

1. **Parse**: `BuildData.wl` reads raw `.seq` files → structured `.wl` Associations
2. **Classify**: `OEISParser.wl` classifies WL code into `Table`, `LinearRecurrence`, `GeneratingFunction`, `PureFunction`, `DownValues`, etc.
3. **Enrich**: LLM generates `PureFunction`, `LLMComment`, `SequenceClassification` (see above)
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
