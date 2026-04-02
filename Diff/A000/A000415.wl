<|
 "PureFunction" -> Function[n, Select[Range[10000], Length[PowersRepresentations[#1, 2, 2]] > 0 &&  !IntegerQ[Sqrt[#1]] & ][[n]]],
 "LLMComment" -> "Numbers that are sums of exactly 2 nonzero squares but not perfect squares themselves; computed by filtering integers using PowersRepresentations and checking they are not perfect squares.",
 "SequenceClassification" -> "NumberTheoretic"
|>