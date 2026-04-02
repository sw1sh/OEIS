<|
 "PureFunction" -> Function[n, Sum[(-1)^(k - 1)*Binomial[3*n, n - k]*(k/n)*Fibonacci[k - 2], {k, 1, n}]],
 "LLMComment" -> "Counts certain rooted planar maps; computed via a signed sum involving binomial coefficients and Fibonacci numbers.",
 "SequenceClassification" -> "Combinatorial"
|>