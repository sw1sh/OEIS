<|
 "PureFunction" -> Function[n, Length[Select[Range[2^n], Function[m, AllTrue[FactorInteger[m][[All,1]],  !MemberQ[{3, 5}, Mod[#1, 8]] & ]]]]],
 "LLMComment" -> "Number of integers <= 2^n of form x^2 - 2y^2. Counts integers with no prime factor congruent to 3 or 5 mod 8.",
 "SequenceClassification" -> "NumberTheoretic"
|>