<|
 "PureFunction" -> Function[n, If[n == 1, 1, NestWhile[#1 + 1 & , n, Not @* PrimePowerQ]]],
 "LLMComment" -> "Smallest prime power greater than or equal to n, including 1 as the zeroth power of any prime.",
 "SequenceClassification" -> "NumberTheoretic"
|>