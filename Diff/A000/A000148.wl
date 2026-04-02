<|
 "PureFunction" -> Function[n, Sum[Min[xi, Floor[(n - xi^(2/3))^(3/2)]], {xi, 1, Floor[n^(3/2)]}]],
 "LLMComment" -> "Counts partitions of n into non-integral powers (x^(2/3) type terms), computed via a direct summation over valid base values.",
 "SequenceClassification" -> "Combinatorial"
|>