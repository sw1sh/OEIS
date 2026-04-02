<|
 "PureFunction" -> Function[n, If[n == 0, 1, 8*DivisorSum[n, If[Mod[#1, 4] > 0, #1, 0] & ]]],
 "LLMComment" -> "Counts the number of ways to write n as a sum of 4 squares using Jacobi's formula: 8 times the sum of divisors of n not divisible by 4.",
 "SequenceClassification" -> "NumberTheoretic"
|>