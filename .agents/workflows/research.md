---
description: Research and derive PureFunctions for OEIS sequences that lack simple closed forms
---

# OEIS Sequence Research

## Purpose
Fill in Missing PureFunctions for sequences that require deeper mathematical research beyond what LLM enrichment can provide.

## Workflow

### 1. Identify Gaps
```bash
cd /path/to/OEIS
wolframscript -f Scripts/FindGaps.wl
```

### 2. Research a Sequence
For each gap `A00XXXX`:

#### a. Create Research Folder
```bash
mkdir -p Research/A00XXXX
```

#### b. Gather Information
- Read OEIS page: `https://oeis.org/A00XXXX`
- Check `MathematicaCode` field in the `.wl` file
- Search for referenced papers
- Download relevant papers to `Research/A00XXXX/`

#### c. Write Research Notes
Create `Research/A00XXXX/notes.md` with:
- Sequence description and mathematical context
- Known formulas and generating functions
- References and links
- Approach for deriving a PureFunction
- Any conjectures or open problems

#### d. Derive PureFunction
Options (in order of preference):
1. **Direct formula**: `Function[n, ...]` using built-in WL functions
2. **Recurrence**: `Function[n, RecurrenceTable[...]]` or `RSolve`
3. **Generating function**: `Function[n, SeriesCoefficient[..., {x, 0, n}]]`
4. **Table lookup**: If requires expensive computation
5. **Euler transform / Polya enumeration**: For combinatorial sequences
6. **Mark as Conjectured**: If formula exists but is unproven

#### e. Verify Against Data
```wolfram
d = Get["Data/A000/A00XXXX.wl"];
pf = d["PureFunction"];
seq = d["Sequence"];
off = d["Offset"][[1]];
Table[{off + i - 1, seq[[i]], pf[off + i - 1]}, {i, 1, Min[5, Length[seq]]}]
```

#### f. Prove with Lean (optional)
For sequences with conjectured formulas:
- Write a Lean proof in `Research/A00XXXX/proof.lean`
- Document the proof in `notes.md`

### 3. Save PureFunction
```wolfram
f = "Data/A000/A00XXXX.wl";
d = Get[f];
d["PureFunction"] = Function[n, ...];
d["LLMComment"] = "Description of the formula and derivation.";
d["SequenceClassification"] = "NumberTheoretic";
str = ToString[d, InputForm];
str = StringReplace[str, "<|" -> "<|\n "];
str = StringReplace[str, ", \"" -> ",\n \""];
str = StringReplace[str, "|>" -> "\n|>"];
Export[f, str, "Text"];
```

### 4. Batch Verify
```bash
wolframscript -f Scripts/VerifyPureFunctions.wl
```

## Sequence Categories by Difficulty

### Easy (direct formula likely exists)
- Arithmetic sequences, polynomials
- Simple recurrences with explicit OEIS Mathematica code
- Multiplicative functions expressible with DivisorSigma, EulerPhi, etc.

### Medium (requires derivation)
- Generating function coefficient extraction
- Polya enumeration for labeled/unlabeled structures
- Quadratic form representations (SquaresR, lattice point counts)

### Hard (requires research)
- Chemical enumeration (isomers, alkanes)
- Graph/tree counting without known closed forms
- Sequences related to open conjectures
- Sequences requiring custom algorithms (e.g., N-queens)

## Key WL Functions
- `SquaresR[k, n]`, `PartitionsP[n]`, `PartitionsQ[n]`
- `DivisorSigma[k, n]`, `EulerPhi[n]`, `MoebiusMu[n]`
- `SeriesCoefficient[f, {x, 0, n}]`, `CoefficientList[Series[...], x]`
- `RecurrenceTable[{...}, a, {n, 0, max}]`, `RSolve[{...}, a[n], n]`
