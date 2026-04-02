<|
 "PureFunction" -> Function[n, Module[{L}, L[s_, km_] := Sum[JacobiSymbol[-n, 2*k + 1]/(2*k + 1)^s, {k, 0, km}]; Round[6!*L[7, 4096]*((2*(n/Pi))^7/Sqrt[n])]]],
 "LLMComment" -> "Generalized class numbers c_(n,3), translated from the Mathematica code c[a_/;a>1,n_,km_] with n fixed to 3 and using the Jacobi-symbol Dirichlet series.",
 "SequenceClassification" -> "NumberTheoretic"
|>