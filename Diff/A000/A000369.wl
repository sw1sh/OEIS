<|
 "PureFunction" -> Function[n, Module[{a, row, col, k, t}, a[r_, c_] /; r >= c >= 1 := a[r, c] = (4*(r - 1) - c)*a[r - 1, c] + a[r - 1, c - 1]; a[r_, c_] /; r < c = 0; a[_, 0] = 0; a[1, 1] = 1; k = Ceiling[(Sqrt[8*n + 1] - 1)/2]; row = k; col = n - k*((k - 1)/2); a[row, col]]],
 "LLMComment" -> "Triangle of generalized Stirling numbers related to A049213, computed by converting linear index n to (row,col) and using the recurrence a(n,m)=(4(n-1)-m)*a(n-1,m)+a(n-1,m-1).",
 "SequenceClassification" -> "Combinatorial"
|>