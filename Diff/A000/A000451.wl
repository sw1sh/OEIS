<|
 "PureFunction" -> Function[n, If[n == 1, 0, First[FirstPosition[Table[Count[Tuples[Range[0, Floor[Sqrt[k]]], 3], {x_, y_, z_} /; x <= y <= z && x^2 + y^2 + z^2 == k], {k, 1, 2000}], _?(#1 >= n & )]]]],
 "LLMComment" -> "Smallest number that is the sum of 3 squares in at least n ways; translated from the given Mathematica enumeration over x<=y<=z.",
 "SequenceClassification" -> "Combinatorial"
|>