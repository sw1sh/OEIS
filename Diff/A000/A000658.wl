<|
 "PureFunction" -> Function[n, Sum[Binomial[n, k]^2*Binomial[2*k, k]^2*Binomial[2*k, n - k], {k, 0, n}]],
 "LLMComment" -> "Strehl's sequence C_n^(3): sum over k of C(n,k)^2 * C(2k,k)^2 * C(2k,n-k), computed directly via the summation formula.",
 "SequenceClassification" -> "Combinatorial"
|>