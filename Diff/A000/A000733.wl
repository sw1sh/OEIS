<|
 "PureFunction" -> Function[n, Module[{t}, t[m_, 0] := If[m == 0, 1, PartitionsP[m - 1]]; t[m_, k_] := t[m, k] = t[m, k - 1] + t[m - 1, m - k]; t[n, n]]],
 "LLMComment" -> "Boustrophedon transform of partition numbers, computed via a triangular recurrence where each row alternately sums forward and backward.",
 "SequenceClassification" -> "Combinatorial"
|>