<|
 "PureFunction" -> Function[n, Module[{s = 0}, Switch[Mod[n, 4], 2 | 3, 0, _, Do[s += permcount[4*p]*2^edges[p]*If[OddQ[n], n*2^Length[p], 1], {p, IntegerPartitions[Quotient[n, 4]]}]; s/n!]]],
 "LLMComment" -> "Number of self-complementary graphs with n nodes; translated directly from the Mathematica code using permcount and edges over IntegerPartitions.",
 "SequenceClassification" -> "Combinatorial"
|>