<|
 "PureFunction" -> Function[n, Sum[(-1)^k*(n!/k!), {k, 0, n - 1}]],
 "LLMComment" -> "Computes the number of permutations of [n] with exactly one fixed point (rencontres numbers) using the closed-form sum: n! * Sum_{k=0}^{n-1} (-1)^k/k!",
 "SequenceClassification" -> "Combinatorial"
|>