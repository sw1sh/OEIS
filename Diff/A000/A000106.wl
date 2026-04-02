<|
 "PureFunction" -> Function[n, Module[{b, coeffs}, b[1] = 1; b[m_] := b[m] = Sum[k*b[k]*Sum[b[m - j*k], {j, 1, Quotient[m - 1, k]}], {k, 1, m - 1}]/(m - 1); coeffs = Table[b[k], {k, 1, n - 1}]; Sum[coeffs[[i]]*coeffs[[n - i]], {i, 1, n - 1}]]],
 "LLMComment" -> "Self-convolution of rooted tree numbers A000081; translated from the Mathematica recurrence for b[n] and a[n] as the coefficient of B[x]^2.",
 "SequenceClassification" -> "Combinatorial"
|>