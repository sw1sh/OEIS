<|
 "PureFunction" -> Function[n, If[n == 1, 1, Module[{target = n, t = ConstantArray[0, n], rep = 1, last = 0, k = 1, r}, t[[1]] = 1; While[Times @@ t == 0, k++; r = Length[NestWhileList[If[EvenQ[#1], #1/2, 3*#1 + 1] & , k, #1 > 1 & ]] - 1; If[r == last, rep++, If[Inequality[0, Less, rep, LessEqual, target] && t[[rep]] == 0, t[[rep]] = k - rep]; last = r; rep = 1]]; t[[n]]]]],
 "LLMComment" -> "First occurrence of n consecutive numbers with the same total stopping time in the 3x+1 problem; translated directly from the provided Mathematica code.",
 "SequenceClassification" -> "NumberTheoretic"
|>