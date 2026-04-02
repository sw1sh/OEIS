<|
 "PureFunction" -> Function[n, If[n == 0, 0, If[n == 1, 1, Block[{a}, a[1] = 1; a[m_] := a[m] = Sum[a[m - j]*DivisorSum[j, Function[d, d*a[d]]], {j, m - 1}]/(m - 1); a[n]]]]],
 "LLMComment" -> "Computes the number of unlabeled rooted trees using a recurrence relation derived from the Polya enumeration theorem and its generating function.",
 "SequenceClassification" -> "Combinatorial"
|>