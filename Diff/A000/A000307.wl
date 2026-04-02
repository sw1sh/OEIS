<|
 "PureFunction" -> Function[n, If[n == 0, 1, Sum[StirlingS2[n, k]*StirlingS2[k, m]*StirlingS2[m, r], {r, 1, n}, {m, r, n}, {k, m, n}]]],
 "LLMComment" -> "Counts 4-level labeled rooted trees with n leaves; computed via triple sum of Stirling numbers of the second kind based on Kruchinin's formula.",
 "SequenceClassification" -> "Combinatorial"
|>