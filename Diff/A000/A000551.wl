<|
 "PureFunction" -> Function[n, n*(n - 1)*Sum[k^(n - 2 - k)*Binomial[n - 2, k - 1], {k, 1, n - 2}]],
 "LLMComment" -> "Counts labeled rooted trees of height exactly 2 with n nodes; computed via a closed-form sum using n*(n-1)*Sum[k^(n-2-k)*Binomial[n-2,k-1], {k,1,n-2}].",
 "SequenceClassification" -> "Combinatorial"
|>