<|
 "PureFunction" -> Function[n, 2*n - 1 - Mod[DigitCount[n - 1, 2, 1], 2]],
 "LLMComment" -> "Odious numbers are integers with an odd binary weight; a(n) is calculated using the bit parity of n-1.",
 "SequenceClassification" -> "NumberTheoretic"
|>