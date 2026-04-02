<|
 "PureFunction" -> Function[n, Module[{m = n + 5}, Coefficient[x*Product[(1 - x^k)^(-PartitionsP[k - 1]), {k, 1, m}] + O[x]^(n + 1), x, n] - PartitionsP[n - 1]]],
 "LLMComment" -> "Counts n-node rooted trees of height exactly 3, computed via generating function using partition numbers, subtracting PartitionsP[n-1] (height <= 2 trees) from A001383 (height <= 3 trees).",
 "SequenceClassification" -> "Combinatorial"
|>