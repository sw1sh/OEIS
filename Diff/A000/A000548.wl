<|
 "PureFunction" -> Function[n, Select[Range[10000], Function[k, k == 1 || AllTrue[FactorInteger[k][[All,1]], Mod[#1, 4] != 1 & ]]][[n]]^2],
 "LLMComment" -> "Squares of positive integers that have no prime factor congruent to 1 mod 4; computed by filtering integers whose prime factors are all 2, 3 mod 4, or equal to 2, then squaring.",
 "SequenceClassification" -> "NumberTheoretic"
|>