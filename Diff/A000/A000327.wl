<|
 "PureFunction" -> Function[n, Sum[Min[x1 - 1, Floor[(n - x1^(2/3))^(3/2)]], {x1, 2, Floor[n^(3/2)]}]],
 "LLMComment" -> "Counts partitions of n into non-integral powers (pairs x1^(2/3)+x2^(2/3) <= n with x1<x2 integers); uses a direct summation over valid x1 values.",
 "SequenceClassification" -> "Combinatorial"
|>