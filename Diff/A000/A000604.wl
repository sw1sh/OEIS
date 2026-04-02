<|
 "PureFunction" -> Function[n, Sum[Boole[x^2 + y^2 + z^2 <= n^2], {x, 0, n}, {y, 0, Floor[Sqrt[n^2 - x^2]]}, {z, 0, Floor[Sqrt[n^2 - x^2 - y^2]]}]],
 "LLMComment" -> "Counts nonnegative integer solutions to x^2+y^2+z^2<=n^2 by directly summing over valid (x,y,z) triples using nested loops with integer bounds.",
 "SequenceClassification" -> "Combinatorial"
|>