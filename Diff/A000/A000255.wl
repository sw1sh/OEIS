<|
 "PureFunction" -> Function[n, Sum[(-1)^k*(n - k + 1)*(n!/k!), {k, 0, n}]],
 "LLMComment" -> "Computes a(n) = Sum_{k=0..n} (-1)^k*(n-k+1)*n!/k!, which equals Subfactorial[n]+Subfactorial[n+1]; uses the closed-form summation formula.",
 "SequenceClassification" -> "Combinatorial"
|>