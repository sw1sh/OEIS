<|
 "PureFunction" -> Function[n, Module[{b, a}, b[0] = 0; b[1] = 1; b[k_] := b[k] = Sum[Sum[d*b[d], {d, Divisors[j]}]*b[k - j], {j, 1, k - 1}]/(k - 1); a[0] = 0; a[k_] := a[k] = b[k] + Sum[a[k - i]*b[i], {i, 1, k - 1}]; a[n]]],
 "LLMComment" -> "Counts rooted trees with n nodes and one labeled node (vertebrates), computed via a recursive formula using the rooted tree generating function A000081 and its convolution.",
 "SequenceClassification" -> "Combinatorial"
|>