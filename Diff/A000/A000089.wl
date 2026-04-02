<|
 "PureFunction" -> Function[n, Length[Select[Range[n], Mod[#1^2 + 1, n] == 0 & ]]],
 "LLMComment" -> "Number of solutions to x^2 + 1 = 0 (mod n). Direct enumeration.",
 "SequenceClassification" -> "NumberTheoretic"
|>