<|
 "PureFunction" -> Function[n, Sum[StirlingS2[n, k]*StirlingS2[k, 3], {k, 0, n}]],
 "LLMComment" -> "Generalized Stirling numbers of the second kind: a(n) = sum over k of S(n,k)*S(k,3), computed directly via the double sum formula.",
 "SequenceClassification" -> "Combinatorial"
|>