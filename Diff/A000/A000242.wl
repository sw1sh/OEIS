<|
 "PureFunction" -> Function[n, Module[{b}, b[0] = 0; b[1] = 1; Do[b[m] = Sum[k*b[k]*Sum[b[m - j*k], {j, 1, Quotient[m - 1, k]}], {k, 1, m - 1}]/(m - 1), {m, 2, n}]; Sum[b[i]*b[j]*b[n - i - j], {i, 1, n - 2}, {j, 1, n - i - 1}]]],
 "LLMComment" -> "Number of linear forests of 3 rooted trees; translated from the Mathematica rooted-tree recurrence for b[n] and then cubed generating function B(x)^3.",
 "SequenceClassification" -> "Combinatorial"
|>