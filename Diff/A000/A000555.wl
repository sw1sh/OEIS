<|
 "PureFunction" -> Function[n, n*(n - 1)*(Sum[k^(n - k - 2)*Binomial[n - 2, k - 1], {k, 1, n - 2}] - 2^(n - 2) + 1)],
 "LLMComment" -> "Counts labeled trees of diameter exactly 4 with n nodes, computed via the formula for diameter<=4 trees minus diameter<=3 trees, using a sum over subtree sizes.",
 "SequenceClassification" -> "Combinatorial"
|>