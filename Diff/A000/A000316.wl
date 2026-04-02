<|
 "PureFunction" -> Function[n, Module[{b}, b[0] = 1; b[1] = 0; b[2] = 1; b[k_] := b[k] = k*(2*k - 1)*b[k - 1] + 2*k*(k - 1)*b[k - 2] - (2*k - 1); b[n]*2^n]],
 "LLMComment" -> "Counts arrangements of a shuffled duplicate deck with no matches next to the original ordered deck; uses the recurrence for A000459 (scaled by 2^n) with memoization.",
 "SequenceClassification" -> "Combinatorial"
|>