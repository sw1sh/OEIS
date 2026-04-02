<|
 "PureFunction" -> Function[n, Count[DeleteDuplicates[Flatten[Table[2*x^2 + 5*y^2, {x, 0, Floor[Sqrt[2^n/2]]}, {y, 0, Floor[Sqrt[2^n/5]]}]]], k_ /; Inequality[0, Less, k, LessEqual, 2^n]]],
 "LLMComment" -> "Counts positive integers <= 2^n representable as 2 x^2 + 5 y^2; translated from the Java constructor super(2, 5).",
 "SequenceClassification" -> "NumberTheoretic"
|>