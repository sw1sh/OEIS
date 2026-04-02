<|
 "PureFunction" -> Function[n, Round[If[n == 1, 2, 1/Sqrt[n]]*(2*3 - 1)!*Sum[JacobiSymbol[-n, 2*k + 1]/(2*k + 1)^(2*3), {k, 0, 2000}]*(2*(n/Pi))^(2*3)]],
 "LLMComment" -> "Generalized tangent numbers d_(n,3), translated from the Mathematica code d[a,3,km] with a sufficiently large truncation for the L-series sum.",
 "SequenceClassification" -> "NumberTheoretic"
|>