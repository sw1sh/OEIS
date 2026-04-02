<|
 "PureFunction" -> Function[n, Sum[If[Divisible[n, k], MoebiusMu[n/k]*Binomial[k - 1, 4], 0], {k, 1, n}]],
 "LLMComment" -> "Counts compositions of n into 5 ordered relatively prime parts using the Mobius transform of binomial(n-1,4), summing over divisors of n.",
 "SequenceClassification" -> "Combinatorial"
|>