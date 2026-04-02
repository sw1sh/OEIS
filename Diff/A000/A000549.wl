<|
 "PureFunction" -> Function[n, Select[Range[1, 10^6], Sum[Boole[x^2 + y^2 == #1], {x, 0, Floor[Sqrt[#1]]}, {y, 0, Floor[Sqrt[#1]]}] > 0 && Sum[Boole[x^2 + y^2 + z^2 == #1], {x, 1, Floor[Sqrt[#1]]}, {y, 1, Floor[Sqrt[#1]]}, {z, 1, Floor[Sqrt[#1]]}] == 0 & ][[n]]],
 "LLMComment" -> "Numbers that are the sum of 2 squares but not sum of 3 nonzero squares; reimplemented from the given Mathematica/PARI code.",
 "SequenceClassification" -> "NumberTheoretic"
|>