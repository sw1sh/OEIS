---
description: Research and derive PureFunctions for OEIS sequences that lack simple closed forms
---

# OEIS Sequence Research

## Purpose
Fill in Missing PureFunctions for sequences that require deeper mathematical research beyond what LLM enrichment can provide.

## Quick Start
Run all scripts from the OEIS project root:
```bash
wolframscript -f Scripts/FindGaps.wl          # List all Missing PFs
wolframscript -f Scripts/TriageGaps.wl        # Categorize by difficulty
wolframscript -f Scripts/VerifyPureFunctions.wl  # Verify all PFs
```

## Research Workflow

### 1. Get the OEIS Internal Page
The key source of formulas is the **OEIS internal format** page, which preserves Mathematica code and formulas. Fetch it via:

```wolfram
resp = URLRead["https://oeis.org/AXXXXXX/internal"];
lines = StringSplit[resp["Body"], "\n"];

(* Extract formula lines *)
fLines = Select[lines, StringContainsQ[#, "%F"] &];
(* Extract Mathematica code *)
tLines = Select[lines, StringContainsQ[#, "%t"] &];

(* Clean HTML entities *)
clean[s_] := StringReplace[s, {"&gt;" -> ">", "&lt;" -> "<", "&#43;" -> "+",
  RegularExpression["<[^>]*>"] -> ""}]
```

> [!IMPORTANT]
> The normal OEIS HTML page strips formulas and code when converted to markdown.
> **Always use the `/internal` endpoint** to get actual formulas and Mathematica code.

### 2. Create Research Folder
```bash
mkdir -p Research/AXXXXXX
```
Create `Research/AXXXXXX/notes.md` documenting:
- Sequence definition and mathematical context
- Verified formula with source attribution
- Alternative formulas considered
- Verification results

### 3. Test Formula Candidates
```wolfram
d = Get["Data/A000/AXXXXXX.wl"];
seq = d["Sequence"][[1;;5]];
off = d["Offset"][[1]];
Print["Target: ", seq];
Print["Formula: ", Table[candidateFormula[off + i - 1], {i, 1, 5}]];
```

> [!WARNING]
> Common pitfalls:
> - **Offset mismatch**: OEIS offset says where the sequence starts (e.g., offset=0 means a(0) is first term)
> - **0^0 = Indeterminate**: Always add `If[n == 0, 1, ...]` for n^n type formulas
> - **Return[] in PF**: Some WL code uses Return[] which doesn't work in Function[]
> - **E.g.f. vs o.g.f.**: E.g.f. coefficients need `n!` multiplier, o.g.f. don't
> - **Slow PFs**: If verification takes >5s per term, the PF is too slow for batch use

### 4. Common Formula Patterns

#### Generating Function Coefficient Extraction
```wolfram
(* Ordinary g.f. *)
Function[n, SeriesCoefficient[gf, {x, 0, n}]]

(* Exponential g.f. *)
Function[n, n! SeriesCoefficient[egf, {x, 0, n}]]
```

#### Euler Polynomial Approach (Generalized Tangent Numbers)
```wolfram
(* d(k,n) — Shanks generalized tangent/Euler numbers *)
(* Use EulerE polynomials with specific arguments *)
Function[n, (-1)^(n+1) * (2k)^(2n+1) * EulerE[2n+1, 1/(2k)]]
```

#### Product Generating Functions (Partition/Fibonacci reps)
```wolfram
(* Representations as sum of distinct elements from a set S *)
Function[n, Module[{p},
  p = Product[1 + x^s, {s, Select[S, # <= n &]}];
  Coefficient[p, x, n]]]
```

#### Filtering/Counting Sequences
```wolfram
(* n-th number satisfying property P *)
Function[n, Module[{count = 0, k = startVal},
  While[count < n, k++; If[propertyP[k], count++]];
  k]]
```

### 5. Save and Verify
```wolfram
addPF[id, pf, comment, class] := Module[{f, d, str},
  f = FileNameJoin[{Directory[], "Data", "A000", id <> ".wl"}];
  d = Get[f]; d["PureFunction"] = pf;
  d["LLMComment"] = comment; d["SequenceClassification"] = class;
  str = ToString[d, InputForm];
  str = StringReplace[str, {"<|" -> "<|\n ", ", \"" -> ",\n \"", "|>" -> "\n|>"}];
  Export[f, str, "Text"];
]
```

Then run: `wolframscript -f Scripts/VerifyPureFunctions.wl`

## Lessons Learned
1. **OEIS `/internal` endpoint** is the gold mine — has raw Mathematica code and formulas
2. **EulerE polynomials** solve entire families of generalized tangent numbers
3. **SeriesCoefficient** handles most generating function sequences
4. **Time constraint**: Some PureFunctions (Pisano periods, graph enumeration) are computationally intractable even with known formulas — mark these `Missing["NotAvailable"]`
5. **Always verify**: Check first 3–5 terms against stored sequence data before saving
