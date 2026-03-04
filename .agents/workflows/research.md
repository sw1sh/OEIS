---
description: Research and derive PureFunctions for OEIS sequences that lack simple closed forms
---

# OEIS Sequence Research

## Purpose
Fill in Missing PureFunctions for sequences that require deeper mathematical research beyond what LLM enrichment can provide. This includes sequences involving:
- Complex generating functions
- Recursive tree/graph enumeration
- Modular arithmetic with multiplicative structure
- Chemical/physical enumeration (e.g., isomers, lattice animals)

## Workflow

### 1. Identify Gaps
Run the gap finder to list sequences with Missing PureFunctions:
```bash
wolframscript -f /tmp/find_gaps.wl
```

### 2. Research a Sequence
For each gap `A00XXXX`:

#### a. Create Research Folder
```bash
mkdir -p /Users/swish/src/OEIS/Research/A00XXXX
```

#### b. Gather Information
- Read the OEIS page: `https://oeis.org/A00XXXX`
- Check the `MathematicaCode` field in the `.wl` file
- Search for papers referenced in the `References` or `Links` fields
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
4. **Table lookup**: If the sequence is finite or requires expensive computation
5. **Euler transform / Polya enumeration**: For combinatorial sequences
6. **Mark as Conjectured**: If formula exists but is unproven

#### e. Verify Against Data
```wolfram
d = Get["/Users/swish/src/OEIS/Data/A000/A00XXXX.wl"];
pf = d["PureFunction"];
seq = d["Sequence"];
off = d["Offset"][[1]];
Table[{off + i - 1, seq[[i]], pf[off + i - 1]}, {i, 1, Min[5, Length[seq]]}]
```

#### f. Prove with Lean (optional)
For sequences with conjectured formulas:
- Write a Lean proof in `Research/A00XXXX/proof.lean`
- Verify the formula matches the sequence definition
- Document the proof in `notes.md`

### 3. Save PureFunction
```wolfram
f = "/Users/swish/src/OEIS/Data/A000/A00XXXX.wl";
d = Get[f];
d["PureFunction"] = Function[n, ...];
d["LLMComment"] = "Description of the formula and derivation.";
d["SequenceClassification"] = "NumberTheoretic"; (* or Combinatorial, etc. *)
str = ToString[d, InputForm];
str = StringReplace[str, "<|" -> "<|\n "];
str = StringReplace[str, ", \"" -> ",\n \""];
str = StringReplace[str, "|>" -> "\n|>"];
Export[f, str, "Text"];
```

### 4. Batch Verify
Run verification after each batch of fixes:
```bash
wolframscript -f /tmp/verify_pf.wl
```

## Sequence Categories by Difficulty

### Easy (direct formula likely exists)
- Arithmetic progressions, polynomial sequences
- Sequences defined by simple recurrences
- Sequences with explicit OEIS Mathematica code

### Medium (requires derivation)
- Multiplicative functions
- Sequences defined by generating functions
- Combinatorial sequences with Polya enumeration

### Hard (requires research)
- Chemical enumeration (isomers, alkanes, etc.)
- Graph/tree counting without known closed forms
- Sequences related to open conjectures
- Sequences requiring custom algorithms

## Key WL Functions for Research
- `SquaresR[k, n]` — representations as sum of k squares
- `PartitionsP[n]`, `PartitionsQ[n]` — partition functions
- `DivisorSigma[k, n]` — divisor sum functions
- `EulerPhi[n]`, `MoebiusMu[n]` — number theoretic
- `SeriesCoefficient[f, {x, 0, n}]` — extract GF coefficient
- `CoefficientList[Series[...], x]` — batch extract
- `RecurrenceTable[{...}, a, {n, 0, max}]` — compute recurrences
- `RSolve[{...}, a[n], n]` — solve recurrences symbolically
