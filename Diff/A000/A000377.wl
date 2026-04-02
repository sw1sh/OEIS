<|
 "PureFunction" -> Function[n, If[n < 1, Boole[n == 0], DivisorSum[n, KroneckerSymbol[-6, #1] & ]]],
 "LLMComment" -> "Counts representations related to Ramanujan theta functions; computes the Dirichlet series coefficient via summing the Kronecker symbol (-6/d) over divisors of n.",
 "SequenceClassification" -> "NumberTheoretic"
|>