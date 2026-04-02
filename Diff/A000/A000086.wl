<|
 "PureFunction" -> Function[n, Length[Select[Range[n], Mod[#1^2 - #1 + 1, n] == 0 & ]]],
 "LLMComment" -> "Counts solutions to x^2 - x + 1 = 0 (mod n) via direct enumeration.",
 "SequenceClassification" -> "NumberTheoretic"
|>