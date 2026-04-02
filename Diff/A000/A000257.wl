<|
 "PureFunction" -> Function[n, If[n == 0, 1, 3*2^(n - 1)*(CatalanNumber[n]/(n + 2))]],
 "LLMComment" -> "Counts rooted bicubic maps; uses the closed form a(n) = 3*2^(n-1)*C(n)/(n+2) for n>=1 where C(n) is the nth Catalan number, and a(0)=1.",
 "SequenceClassification" -> "Combinatorial"
|>