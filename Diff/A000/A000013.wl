<|
 "PureFunction" -> Function[n, If[n < 1, Boole[n == 0], DivisorSum[n, EulerPhi[2*#1]*2^(n/#1) & ]/(2*n)]],
 "LLMComment" -> "Translated from Mathematica: a[n_] := If[n < 1, Boole[n == 0], DivisorSum[n, EulerPhi[2 #] 2^(n/#) &] / (2 n). Number of n-bead binary necklaces.",
 "SequenceClassification" -> "Combinatorial"
|>