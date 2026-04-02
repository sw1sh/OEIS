<|
 "PureFunction" -> Function[n, Module[{max = Floor[n^(3/2)], vals}, vals = N[Range[max]^(2/3), 50]; Count[Subsets[Range[max], {3}, Multiset -> True], {a_, b_, c_} /; vals[[a]] + vals[[b]] + vals[[c]] <= n]]],
 "LLMComment" -> "Number of partitions of n into three non-integral 2/3 powers; translated from the provided Java triple-loop counting algorithm.",
 "SequenceClassification" -> "Combinatorial"
|>