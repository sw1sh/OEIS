<|
 "PureFunction" -> Function[n, Module[{t}, t[m_, 0] := 2*m + 1; t[m_, k_] := t[m, k] = t[m, k - 1] + t[m - 1, m - k]; t[n, n]]],
 "LLMComment" -> "Boustrophedon transform of odd numbers (2n+1), computed via the standard boustrophedon triangle recurrence starting with t[n,0]=2n+1.",
 "SequenceClassification" -> "Combinatorial"
|>