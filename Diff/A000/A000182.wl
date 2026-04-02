<|
 "PureFunction" -> Function[n, Sum[2^(2*n - 1 - k)*(-1)^(n + k)*k!*StirlingS2[2*n - 1, k], {k, 1, 2*n - 1}]],
 "LLMComment" -> "Tangent (Zag) numbers, coefficients in the e.g.f. tan(x); computed via a sum involving Stirling numbers of the second kind (1-indexed: a(n) corresponds to the (2n-1)-th derivative).",
 "SequenceClassification" -> "Combinatorial"
|>