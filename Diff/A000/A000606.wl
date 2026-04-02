<|
 "PureFunction" -> Function[n, Count[Flatten[Table[x^2 + y^2 + z^2, {x, 0, Floor[Sqrt[n]]}, {y, 0, Floor[Sqrt[n]]}, {z, 0, Floor[Sqrt[n]]}], 2], _?(#1 <= n & )]],
 "LLMComment" -> "Number of nonnegative solutions to x^2 + y^2 + z^2 <= n; translated from the Mathematica brute-force enumeration code.",
 "SequenceClassification" -> "Combinatorial"
|>