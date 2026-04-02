<|
 "PureFunction" -> Function[n, (n - 1)!*Sum[n^k/k!, {k, 0, n - 2}]],
 "LLMComment" -> "Computes the normalized total height of all nodes in all rooted trees with n labeled nodes using the closed-form formula (n-1)! * Sum_{k=0}^{n-2} n^k/k!",
 "SequenceClassification" -> "Combinatorial"
|>