<|
 "PureFunction" -> Function[n, Sum[(-1)^(n - k)*k!*Binomial[n + k, 2*k], {k, 0, n}]],
 "LLMComment" -> "Sums of menage numbers computed via closed-form sum: Sum_{k=0}^{n} (-1)^(n-k) * k! * Binomial[n+k, 2k]",
 "SequenceClassification" -> "Combinatorial"
|>