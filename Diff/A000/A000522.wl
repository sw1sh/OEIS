<|
 "PureFunction" -> Function[n, Round[E*Gamma[n + 1, 1]]],
 "LLMComment" -> "Counts total ordered k-tuples of distinct elements from an n-set via Sum[n!/k!,{k,0,n}]; uses the closed form E*Gamma[n+1,1] (upper incomplete gamma function) with rounding to get exact integers.",
 "SequenceClassification" -> "Combinatorial"
|>