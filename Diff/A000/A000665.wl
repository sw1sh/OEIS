<|
 "PureFunction" -> Function[n, If[n == 0, 1, Sum[permcount[p]*2^edges[p], {p, IntegerPartitions[n]}]/n!]],
 "LLMComment" -> "Number of 3-uniform hypergraphs on n unlabeled nodes; translated from the PARI/Mathematica partition-sum code using permcount and edges.",
 "SequenceClassification" -> "Combinatorial"
|>