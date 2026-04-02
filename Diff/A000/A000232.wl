<|
 "PureFunction" -> Function[n, Module[{max = n + 20, triangle, p}, While[True, triangle = NestList[Abs[Differences[#1]] & , Prime[Range[max]], n]; p = Position[triangle[[n + 1]], k_ /; k > 2, 1, 1]; If[p =!= {}, Return[p[[1,1]] - 1]]; max *= 2]]],
 "LLMComment" -> "Position minus 1 of the first entry > 2 in the n-th row of the absolute prime-difference triangle; translated from the given Mathematica code with adaptive max.",
 "SequenceClassification" -> "Combinatorial"
|>