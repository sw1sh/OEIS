<|
 "PureFunction" -> Function[n, Count[Range[2^n], k_ /; Length[Select[Range[0, Floor[Sqrt[k/3]]], IntegerQ[Sqrt[k - 3*#1^2]] & ]] > 0]],
 "LLMComment" -> "Number of positive integers <= 2^n of form x^2 + 3 y^2; translated from the given Mathematica brute-force code using an equivalent existence test over nonnegative y.",
 "SequenceClassification" -> "NumberTheoretic"
|>