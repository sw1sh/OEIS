<|
 "PureFunction" -> Function[n, Module[{m = 2*n - 1, x, pi0, j, p}, pi0[t_] := Product[k^Floor[t/k], {k, 1, t}]; j[v_, mm_] := Sum[(-1)^k*((x/2)^(2*k + v)/(k!*(k + v)!)), {k, 0, mm}]; p = Normal[Series[j[1, m]/(2*j[0, m]), {x, 0, m}]]; SeriesCoefficient[p, {x, 0, m}]*pi0[n]*2^(m + 1)]],
 "LLMComment" -> "Constant term of the Rayleigh polynomials; translated from the Mathematica code using truncated Bessel-series ratio.",
 "SequenceClassification" -> "Analytic"
|>