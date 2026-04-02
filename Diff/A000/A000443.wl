<|
 "PureFunction" -> Function[n, Select[Range[5000], Length[PowersRepresentations[#1, 2, 2]] == 3 & ][[n]]],
 "LLMComment" -> "Numbers that are the sum of 2 squares in exactly 3 ways; translated from the provided Mathematica code using PowersRepresentations.",
 "SequenceClassification" -> "NumberTheoretic"
|>