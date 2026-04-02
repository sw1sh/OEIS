<|
 "PureFunction" -> Function[n, Module[{c, b, aVal}, c[0] = 0; c[1] = 1; c[(k_)?OddQ] := c[k] = Sum[c[j]*c[k - j], {j, 1, (k - 1)/2}]; c[(k_)?EvenQ] := c[k] = (1/2)*c[k/2]*(c[k/2] + 1) + Sum[c[j]*c[k - j], {j, 1, k/2 - 1}]; b[x_] := If[IntegerQ[x], c[x + 1], 0]; If[n == 0 || n == 1 || n == 2, 1, b[n/2] - (1/3)*(b[(n - 1)/3] - 1)*b[(n - 1)/3]*(b[(n - 1)/3] + 1) + 2*b[n] - b[n + 1] - Sum[(1/2)*(b[i] - 1)*b[i]*b[-2*i + n - 1], {i, 1, (n - 2)/2}] + Sum[b[i]*Sum[b[j]*b[n - i - j - 1], {j, i, (1/2)*(n - i - 1)}], {i, 1, (n - 1)/3}]]]],
 "LLMComment" -> "Counts 3-valent (boron/binary) trees with n nodes using a recursive formula based on Wedderburn-Etherington numbers (A001190), implementing the Cyvin et al. formula with memoization.",
 "SequenceClassification" -> "Combinatorial"
|>