<|
 "PureFunction" -> Function[n, Select[Range[2, 2*n^2], Length[PowersRepresentations[#1, 2, 2] /. {0, _} -> Sequence[]] > 0 & ][[n]]],
 "LLMComment" -> "Numbers that are the sum of 2 nonzero squares; translated from Mathematica using PowersRepresentations test.",
 "SequenceClassification" -> "NumberTheoretic"
|>