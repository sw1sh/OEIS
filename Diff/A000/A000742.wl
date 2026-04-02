<|
 "PureFunction" -> Function[n, Sum[If[Divisible[n, k], MoebiusMu[n/k]*Binomial[k - 1, 3], 0], {k, 1, n}]],
 "LLMComment" -> "Counts compositions of n into 4 ordered relatively prime parts using the Mobius transform of C(n-1,3); implements the Dirichlet convolution with MoebiusMu directly.",
 "SequenceClassification" -> "NumberTheoretic"
|>