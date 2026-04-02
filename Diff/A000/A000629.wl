<|
 "PureFunction" -> Function[n, If[n == 0, 1, 2*Sum[StirlingS2[n, k]*k!, {k, 0, n}] - Boole[n == 0]]],
 "LLMComment" -> "Counts necklaces of partitions of n+1 labeled beads; computed as 2*OrderedBell(n) - [n=0] using the Fubini/ordered Bell numbers via Stirling numbers, or equivalently PolyLog[-n, 1/2].",
 "SequenceClassification" -> "Combinatorial"
|>