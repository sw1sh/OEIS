<|
 "PureFunction" -> Function[n, Length[Union[(Mod[#1^2, n] & ) /@ Range[0, n - 1]]]],
 "LLMComment" -> "Counts the number of distinct quadratic residues mod n (including 0) by computing all squares mod n and taking the count of unique values.",
 "SequenceClassification" -> "NumberTheoretic"
|>