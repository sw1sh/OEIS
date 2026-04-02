<|
 "PureFunction" -> Function[n, Count[Subsets[Range[Floor[n^(3/2)]]], s_ /; Total[N[s^(2/3), 50]] <= n]],
 "LLMComment" -> "Number of partitions into distinct non-integral powers x^(2/3); translated from the Java subset-counting algorithm.",
 "SequenceClassification" -> "Combinatorial"
|>