<|
 "PureFunction" -> Function[n, If[n == 1, 0, Module[{v = 1, c = 0, d, k, collatz}, collatz[x_] := Module[{y = x, cnt = 0}, While[y != 1, y = If[EvenQ[y], Quotient[y, 2], 3*y + 1]; cnt++]; cnt]; While[True, d = v; For[k = 1, k < n, k++, v = v + 1; With[{t = collatz[v]}, If[c =!= t, c = t; d = v; Break[]]]]; If[d =!= v && collatz[v + 1] =!= c, Return[c]]]]]],
 "LLMComment" -> "Number of steps to reach 1 in sequence A000546; translated from the provided Java implementation using the Collatz step-count from A000546.",
 "SequenceClassification" -> "Recursive"
|>