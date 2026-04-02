<|
 "PureFunction" -> Function[n, (-1)^n + Sum[(-1)^k*Binomial[n, k]*(n - k - 1)!, {k, 0, n - 1}]],
 "LLMComment" -> "Counts cyclic permutations of [n] avoiding i->i+1 (mod n); uses the closed-form alternating sum with binomial coefficients and factorials from Somos's formula.",
 "SequenceClassification" -> "Combinatorial"
|>