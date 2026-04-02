<|
 "PureFunction" -> Function[n, If[n == 0, 1, n!*Sum[Binomial[n - 1, k - 1]/k!, {k, 1, n}]]],
 "LLMComment" -> "Number of sets of lists (partitions into ordered blocks). a(0)=1, a(n) = n! Sum[C(n-1,k-1)/k!].",
 "SequenceClassification" -> "Combinatorial"
|>