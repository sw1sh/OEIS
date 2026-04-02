<|
 "PureFunction" -> Function[n, If[n == 0, 1, Sum[(Total[p]!/Product[i^Count[p, i]*Count[p, i]!, {i, DeleteDuplicates[p]}])*2^(Total[p] + Sum[2*GCD[p[[i]], p[[j]]], {i, 2, Length[p]}, {j, 1, i - 1}]), {p, IntegerPartitions[n]}]/n!]],
 "LLMComment" -> "Number of binary relations on n unlabeled points; translated from the Mathematica/PARI partition-sum code a[n_] using permcount and edges.",
 "SequenceClassification" -> "Combinatorial"
|>