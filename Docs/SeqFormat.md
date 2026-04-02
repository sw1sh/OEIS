# OEIS Internal Format (`.seq` files)

Reference: [oeis.org/eishelp1.html](https://oeis.org/eishelp1.html)

Each `.seq` file contains one sequence entry. Every line has the form:

```
%x Annnnnn content
```

where `x` is a single-character tag and `Annnnnn` is the A-number.

## Field Tags

| Tag | Field | Required | Description |
|-----|-------|----------|-------------|
| `%I` | Identification | ✓ | A-number, former IDs (M-number, N-number), `#revision`, `Mon DD YYYY HH:MM:SS` |
| `%S` | Sequence (line 1) | ✓ | Comma-separated integer terms |
| `%T` | Sequence (line 2) | | Continuation |
| `%U` | Sequence (line 3) | | Continuation |
| `%N` | Name | ✓ | One-line description; `a(n)` = nth term |
| `%C` | Comments | | Notes, interpretations |
| `%D` | References | | Published references |
| `%H` | Links | | URLs (HTML `<a href>` format) |
| `%F` | Formulae | | Math formulae; `A(x)` = generating function |
| `%e` | Examples | | Illustrate initial terms |
| `%Y` | Cross-references | | `Cf. A000040, A000079.` |
| `%K` | Keywords | ✓ | Comma-separated: `nonn`, `easy`, `core`, `hard`, `nice`, `base`, `frac`, `tabl`, etc. |
| `%O` | Offset | ✓ | `a,b` — subscript of first term, position of first `|term| >= 2` |
| `%A` | Author | ✓ | Name and email |
| `%E` | Extensions | | Corrections, extensions |
| `%t` | Mathematica code | | Wolfram Language / Mathematica |
| `%p` | Maple code | | Maple |
| `%o` | Other code | | PARI, Python, SageMath, Magma, etc. Language in parens: `(PARI) code...` |

## Example

```
%I A007299
%S A007299 1,1,1,5,3,60,487
%N A007299 Hadamard matrices of order 4n.
%D A007299 M. Jones, The Catalan numbers, Amer. Math. Monthly, Vol. 256 (1939), pp. 1444-1578.
%F A007299 a(n) = n^4 + 3*n.
%K A007299 nonn,easy,more
%O A007299 1,4
%A A007299 Jane Smith (jsmith(AT)math.www.edu)
```

## Multi-line Fields

Fields like `%C`, `%D`, `%H`, `%F`, `%e`, `%t`, `%p`, `%o` can span multiple lines (same tag repeated). Our parser collects them into lists.

## `%o` Language Grouping

Other-language code blocks start with `(LanguageName)` on the first line:

```
%o A000045 (PARI) a(n) = fibonacci(n)
%o A000045 (Python)
%o A000045 def fib(n):
%o A000045     if n < 2: return n
%o A000045     return fib(n-1) + fib(n-2)
```

Our parser groups these into `<|"PARI" -> {...}, "Python" -> {...}|>`.

## Keywords Reference

| Keyword | Meaning |
|---------|---------|
| `nonn` | No negative terms |
| `sign` | Has negative terms |
| `core` | Core sequence (important) |
| `nice` | Particularly nice |
| `easy` | Easy to compute |
| `hard` | Hard to compute more terms |
| `base` | Depends on base (e.g., decimal) |
| `frac` | Numerators/denominators of fractions |
| `tabl` | Triangle/table read by rows |
| `tabf` | Irregular triangle |
| `mult` | Multiplicative function |
| `cofr` | Continued fraction coefficients |
| `cons` | Decimal expansion of a constant |
| `full` | The full sequence is shown |
| `more` | More terms are desired |
| `dead` | Sequence is dead (error or duplicate) |
| `changed` | Recently changed |

## Enriched Data Format (`.wl` files)

After build and enrichment, each sequence is stored as a Wolfram Association in `Data/A000/A000nnn.wl`.

### FormattedWLCode

Classified WL code blocks stored as `HoldForm` expressions:

```wl
"FormattedWLCode" -> <|
  "Table" -> {HoldForm[Table[DivisorSigma[0, n], {n, 100}]]},
  "GeneratingFunction" -> {HoldForm[CoefficientList[Series[...], q]]},
  "DownValues" -> {HoldForm[a[n_] := ...]}
|>
```

Classification keys: `Table`, `LinearRecurrence`, `RecurrenceTable`, `GeneratingFunction`, `PureFunction`, `DownValues`, `Other`, `Unparseable`.

### Enrichment Fields (LLM-generated)

| Field | Type | Description |
|-------|------|-------------|
| `PureFunction` | HoldForm | `HoldForm[Function[n, ...]]` computing `a(n)` |
| `LLMComment` | String | One-line explanation of what the sequence computes |
| `SequenceClassification` | String | `Arithmetic`, `Combinatorial`, `NumberTheoretic`, `Algebraic`, `Analytic`, `Recursive`, `Other` |
