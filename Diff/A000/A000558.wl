<|
 "PureFunction" -> Function[n, Sum[StirlingS2[n, k]*StirlingS2[k, 2], {k, 0, n}]],
 "LLMComment" -> "Generalized Stirling numbers of the second kind computed as a double sum over Stirling2(n,k)*Stirling2(k,2), with offset starting at n=2.",
 "SequenceClassification" -> "Combinatorial"
|>