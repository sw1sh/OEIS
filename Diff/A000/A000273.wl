<|
 "PureFunction" -> Function[n, If[n == 0, 1, Sum[(Total[p]!/Times @@ Table[i^Counts[p][i]*Counts[p][i]!, {i, Keys[Counts[p]]}])*2^(Sum[2*GCD[p[[i]], p[[j]]], {i, 2, Length[p]}, {j, 1, i - 1}] + Total[p - 1]), {p, IntegerPartitions[n]}]/n!]],
 "LLMComment" -> "Number of unlabeled simple digraphs with n nodes; translated from the PARI/Mathematica partition-sum code using permcount(v) and edges(v).",
 "SequenceClassification" -> "Combinatorial"
|>