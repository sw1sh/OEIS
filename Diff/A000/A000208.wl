<|
 "PureFunction" -> Function[n, If[n == 0, 1, With[{a13 = Function[m, Fold[#1 + EulerPhi[2*#2]*(2^(m/#2)/(2*m)) & , 0, Divisors[m]]]}, If[OddQ[n], a13[2*(n + 1)]/2, (a13[2*(n + 1)] + a13[n + 1])/2]]]],
 "LLMComment" -> "Number of even binary sequences with period 2n; translated directly from the Mathematica code using helper a13 for A000013-like counts.",
 "SequenceClassification" -> "Combinatorial"
|>