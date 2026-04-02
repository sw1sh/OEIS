<|
 "PureFunction" -> Function[n, If[n == 0, 0, FromDigits[Module[{m = n, cubes, q, r, digits = {}}, cubes = Reverse[Rest[TakeWhile[#1 <= n & , Table[k^3, {k, 1, Floor[n^(1/3)] + 1}]]]]; Do[q = Quotient[m, c]; r = Mod[m, c]; AppendTo[digits, q]; m = r, {c, cubes}]; digits]]]],
 "LLMComment" -> "n written in base where place values are positive cubes; translated from the Haskell/Java greedy expansion code.",
 "SequenceClassification" -> "Arithmetic"
|>