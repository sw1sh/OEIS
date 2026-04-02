<|
 "PureFunction" -> Function[n, Module[{p}, p[m_, k_] := p[m, k] = Which[k < 1 || k > m, 0, m >= 2 && k == 1, 2, m >= 2 && 1 <= k <= m, k*p[m - 1, k] + 2*p[m - 1, k - 1] + (m - k)*p[m - 1, k - 2], True, 0]; p[2, 1] = 2; p[n, 5]/2]],
 "LLMComment" -> "Computes half the number of permutations of [n] with exactly 5 sign runs in differences, using a recursive formula p[n,k] for the count of such permutations with k runs.",
 "SequenceClassification" -> "Combinatorial"
|>