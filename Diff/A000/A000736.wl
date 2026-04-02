<|
 "PureFunction" -> Function[n, Module[{t}, t[m_, 0] := If[m == 0, 1, CatalanNumber[m - 1]]; t[m_, k_] := t[m, k] = t[m, k - 1] + t[m - 1, m - k]; t[n, n]]],
 "LLMComment" -> "Boustrophedon transform of Catalan numbers, computed via a triangular recurrence where each row is built from the previous row in alternating directions.",
 "SequenceClassification" -> "Combinatorial"
|>