<|
 "PureFunction" -> Function[n, Sum[(-1)^(n + k)*Binomial[n, k]*k!*3^k, {k, 0, n}]],
 "LLMComment" -> "Computes coefficients of exp(-x)/(1-3x) scaled by n!, using the explicit alternating sum formula over binomial coefficients.",
 "SequenceClassification" -> "Combinatorial"
|>