<|
 "PureFunction" -> Function[n, Select[Range[0, Round[12*(n + 10)]], Mod[#1/4^IntegerExponent[#1, 4], 16] != 14 & ][[n]]],
 "LLMComment" -> "Numbers representable as x^2+y^2+2z^2; uses the characterization that n is NOT of this form iff n/4^v(n) == 14 mod 16, filtering non-negative integers.",
 "SequenceClassification" -> "NumberTheoretic"
|>