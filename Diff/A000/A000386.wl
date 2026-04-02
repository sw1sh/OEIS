<|
 "PureFunction" -> Function[n, If[n < 3, 0, Module[{max = n + 2, f, t}, f[x_, y_] := Sum[k!*((x*y)^k/(1 + x*(y - 1))^(2*k + 1)), {k, 0, max}]; t = MapIndexed[Take[#1, #2[[1]]] & , CoefficientList[Series[f[x, y], {x, 0, max}, {y, 0, max}], {x, y}]]; t[[n + 1,n - 2]]]]],
 "LLMComment" -> "Computes coefficients of menage hit polynomials by extracting the (n-2)-th coefficient from the n-th row of a generating function expansion involving factorial sums.",
 "SequenceClassification" -> "Combinatorial"
|>