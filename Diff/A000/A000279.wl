<|
 "PureFunction" -> Function[n, With[{f = Function[m, HypergeometricPFQ[{-m, -m, -m}, {1, 1}, -1]]}, n^2*((f[n] + 4*f[n - 1])/(n + 1))]],
 "LLMComment" -> "Card matching sequence B[n,1]: computed using Franel numbers (HypergeometricPFQ with {-n,-n,-n},{1,1},-1) via the formula a(n) = n^2*(A000172(n)+4*A000172(n-1))/(n+1).",
 "SequenceClassification" -> "Combinatorial"
|>