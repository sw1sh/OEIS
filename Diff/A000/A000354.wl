<|
 "PureFunction" -> Function[n, Sum[(-1)^(n + k)*Binomial[n, k]*k!*2^k, {k, 0, n}]],
 "LLMComment" -> "Computes a(n) = Sum_{k=0..n} (-1)^(n+k)*C(n,k)*k!*2^k, which are the coefficients of the e.g.f. exp(-x)/(1-2x) scaled by n!, using the explicit alternating sum formula.",
 "SequenceClassification" -> "Combinatorial"
|>