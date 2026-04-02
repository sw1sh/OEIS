<|
 "PureFunction" -> Function[n, Module[{max = n + 5, f, se, coes, t}, If[n <= 3, 0, f[x_, y_] := y*((1 + 3*x - 4*x^2*y - 3*x^2*y^2 - 3*x^3*y^2 + 4*x^4*y^3)/((1 - y - 2*x*y - x*y^2 + x^3*y^3)*(1 - x*y))); se = Series[f[x, y], {x, 0, max}, {y, 0, max}]; coes = CoefficientList[se, {x, y}]; t[nn_, k_] := coes[[k,nn]]; Sum[(-1)^(k + 1)*(n - k + 1)!*t[n + 1, k], {k, 1, n + 1}]]]],
 "LLMComment" -> "Counts discordant permutations of length n; computed via a bivariate generating function series expansion and signed summation, with special cases for n<=3.",
 "SequenceClassification" -> "Combinatorial"
|>