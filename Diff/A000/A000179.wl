<|
 "PureFunction" -> Function[n, If[n == 0, 1, If[n == 1, -1, 2*n*Sum[(-1)^k*Binomial[2*n - k, k]*((n - k)!/(2*n - k)), {k, 0, n}]]]],
 "LLMComment" -> "Menage numbers counting permutations avoiding fixed points and cyclic shifts; uses Touchard's closed-form sum formula with a special case for n=0 returning 1 and n=1 returning -1.",
 "SequenceClassification" -> "Combinatorial"
|>