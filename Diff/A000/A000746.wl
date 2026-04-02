<|
 "PureFunction" -> Function[n, Module[{t}, t[m_, 0] := (m + 1)*((m + 2)/2); t[m_, k_] := t[m, k] = t[m, k - 1] + t[m - 1, m - k]; t[n, n]]],
 "LLMComment" -> "Boustrophedon transform of triangular numbers T(n)=(n+1)(n+2)/2, computed via the boustrophedon triangle recurrence where each row starts with a triangular number and each subsequent entry adds the previous entry in the same row plus an entry from the previous row.",
 "SequenceClassification" -> "Combinatorial"
|>