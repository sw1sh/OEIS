<|
 "PureFunction" -> Function[n, Sum[(-1)^k*(2*n - k - 1)!*((n - k)!/((2*n - 2*k)!*(k - 2)!)), {k, 2, n}]],
 "LLMComment" -> "Computes coefficients of menage hit polynomials using the explicit sum formula involving factorials with alternating signs.",
 "SequenceClassification" -> "Combinatorial"
|>