---
description: OEIS sequence enrichment and research — enrich, verify, fix, and research PureFunctions
---

# OEIS Enrichment & Research

## Quick Commands

Run all from the OEIS project root:

```bash
# Batch LLM enrichment (strict mode — stops on first failure)
wolframscript -f Scripts/LLMEnrich.wl Data <startIndex>

# Lenient mode (skip failures)
wolframscript -f Scripts/LLMEnrich.wl Data <startIndex> --lenient

# Specify model
wolframscript -f Scripts/LLMEnrich.wl Data 1 --model '{"Anthropic","claude-sonnet-4-20250514"}'

# Verify all PureFunctions against stored sequence data
wolframscript -f Scripts/VerifyPureFunctions.wl

# Find sequences with Missing PureFunctions
wolframscript -f Scripts/FindGaps.wl

# Triage Missing sequences by difficulty
wolframscript -f Scripts/TriageGaps.wl

# Export enrichment to Diff/ (for committing)
wolframscript -f Scripts/BuildData.wl --export-diff

# Rebuild Data/ from raw + apply diffs
wolframscript -f Scripts/BuildData.wl --apply-diff
```

## Enrichment Pipeline

### 1. Batch LLM Enrichment

Uses `Scripts/LLMEnrich.wl` with Wolfram `LLMSynthesize`. Configure the model via `--model` flag or edit `$modelSpec` in the script.

**Strict mode** (default): run -> halt on failure -> review -> fix -> resume.
**Lenient mode** (`--lenient`): skip failures, collect all easy wins.

```bash
wolframscript -f Scripts/LLMEnrich.wl Data <nextIndex>
wolframscript -f Scripts/VerifyPureFunctions.wl   # always verify after
```

### 2. Dashboard Enrichment (interactive)

```bash
cd Dashboard && uv run uvicorn server:app
```

1. Select a sequence in the sidebar
2. Use the **Auto-Enrich** tab for batch enrichment, or the **Editor** tab for single sequences
3. Configure the model in the **Prompt** panel (header bar)

Model spec examples: `{"Anthropic","claude-sonnet-4-20250514"}`, `{"OpenAI","gpt-4o"}`, `Automatic`

### 3. Manual Enrichment via Coding Agent

For sequences that automated enrichment can't handle, use an LLM coding agent (Claude Code, etc.):

1. Read the sequence data: `Get["Data/A000/AXXXXXX.wl"]`
2. Check the OEIS page: `https://oeis.org/AXXXXXX/internal` (use `/internal` for raw formulas)
3. Write and test a `Function[n, ...]` that matches the first terms
4. Save enrichment to the Diff file:

```wolfram
enrichment = <|
  "PureFunction" -> Function[n, ...],
  "LLMComment" -> "description of approach",
  "SequenceClassification" -> "NumberTheoretic"
|>;
(* Write to Diff/ *)
Export["Diff/A000/AXXXXXX.wl", ToString[enrichment, InputForm], "Text"];
```

### 4. Fix Failures

When enrichment fails or verification shows errors:

- **Parse failure**: LLM returns valid code but `ToExpression` fails — check for `#`/`&` escaping issues
- **Unparseable code**: Parser can't classify WL code from `.seq` — add patterns to `OEISParser.wl`'s `classifyHeld`
- **Wrong result**: PF computes wrong values — common issues:
  - `0^0 = Indeterminate`: Add `If[n==0, 1, ...]`
  - `Return[]` in PF: Rewrite without Return
  - Wrong offset: Check `d["Offset"][[1]]`
  - E.g.f. vs o.g.f.: E.g.f. coefficients need `n!` multiplier

### 5. Commit Enrichment

After enriching sequences in `Data/`, export the enrichment fields to `Diff/` (which is committed):

```bash
wolframscript -f Scripts/BuildData.wl --export-diff
git add Diff/
git commit -m "Enrich AXXXXXX-AYYYYYY"
```

## Research Workflow

For sequences with `Missing["NotAvailable"]` PureFunctions that need deeper mathematical work.

### 1. Get OEIS Internal Data

The `/internal` endpoint has raw Mathematica code and formulas (the normal HTML page strips them):

```wolfram
resp = URLRead["https://oeis.org/AXXXXXX/internal"];
lines = StringSplit[resp["Body"], "\n"];
fLines = Select[lines, StringContainsQ[#, "%F"] &];  (* formulas *)
tLines = Select[lines, StringContainsQ[#, "%t"] &];  (* Mathematica code *)
```

### 2. Create Research Notes

```bash
mkdir -p Research/AXXXXXX
```

Create `Research/AXXXXXX/notes.md` with: definition, verified formula, source, verification results.

### 3. Test Formula Candidates

```wolfram
d = Get["Data/A000/AXXXXXX.wl"];
seq = d["Sequence"][[1;;5]];
off = d["Offset"][[1]];
Table[{seq[[i]], candidateFormula[off + i - 1]}, {i, 1, 5}]
```

### 4. Common Formula Patterns

```wolfram
(* Ordinary g.f. coefficient *)
Function[n, SeriesCoefficient[gf, {x, 0, n}]]

(* Exponential g.f. coefficient *)
Function[n, n! SeriesCoefficient[egf, {x, 0, n}]]

(* Filtering/counting — n-th number satisfying property P *)
Function[n, Module[{count = 0, k = startVal},
  While[count < n, k++; If[propertyP[k], count++]]; k]]

(* Generalized tangent/Euler numbers via EulerE polynomials *)
Function[n, (-1)^(n+1) * (2k)^(2n+1) * EulerE[2n+1, 1/(2k)]]
```

### 5. Common Pitfalls

- **Offset mismatch**: OEIS offset says where the sequence starts (offset=0 means a(0) is first term)
- **0^0 = Indeterminate**: Always guard n^n-type formulas
- **Return[] in Function[]**: Doesn't work — rewrite control flow
- **E.g.f. vs o.g.f.**: E.g.f. needs `n!` multiplier
- **Slow PFs**: Some formulas (Pisano periods, graph enumeration) are computationally intractable — mark `Missing["NotAvailable"]`
- **Always verify**: Check first 3-5 terms against stored data before saving

## Helper Functions

`Kernel/Helpers.wl` provides non-trivial PARI/Maple shims loaded by the Dashboard and verification scripts:

| Helper | Equivalent | Notes |
|--------|-----------|-------|
| `QFBClassNo[d]` | PARI `qfbclassno(d)` | Class number of binary quadratic forms, discriminant d<0 |
| `Core[n]` | PARI `core(n)` | Squarefree core (product of primes with odd exponent) |
| `SumDigits[n,b]` | PARI `sumdigits(n,b)` | Digit sum; WL's `DigitSum` has reversed arg order |
| `HammingWeight[n]` | PARI `hammingweight(n)` | Binary popcount |

Standard PARI functions map directly to WL built-ins — use them without shims:

| PARI | WL Built-in |
|------|------------|
| `isprime(n)` | `PrimeQ[n]` |
| `sigma(n,k)` | `DivisorSigma[k,n]` |
| `eulerphi(n)` | `EulerPhi[n]` |
| `moebius(n)` | `MoebiusMu[n]` |
| `bigomega(n)` | `PrimeOmega[n]` |
| `omega(n)` | `PrimeNu[n]` |
| `numdiv(n)` | `DivisorSigma[0,n]` |
| `numbpart(n)` | `PartitionsP[n]` |
| `valuation(n,p)` | `IntegerExponent[n,p]` |
| `kronecker(a,b)` | `KroneckerSymbol[a,b]` |

## Data Format

Each `Diff/A000/AXXXXXX.wl` stores enrichment as a plain Association:

```wolfram
<|
 "PureFunction" -> Function[n, Fibonacci[n]],
 "LLMComment" -> "Uses built-in Fibonacci function.",
 "SequenceClassification" -> "Recursive"
|>
```

Full `Data/` files add: `ID`, `Name`, `Offset`, `Sequence`, `Keywords`, `MathematicaCode`, `FormattedWLCode`, `Comments`, `Formulae`, `CrossReferences`, etc.
