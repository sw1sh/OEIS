<|
 "PureFunction" -> Function[n, Subfactorial[n - 2]*Binomial[n, 2]],
 "LLMComment" -> "Counts permutations of [n] with exactly 2 fixed points: choose 2 fixed points in C(n,2) ways, then derange the remaining n-2 elements using the subfactorial.",
 "SequenceClassification" -> "Combinatorial"
|>