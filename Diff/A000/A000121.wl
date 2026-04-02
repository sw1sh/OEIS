<|
 "PureFunction" -> Function[n, Module[{fibs, p, maxf = 30}, fibs = Select[Table[Fibonacci[i], {i, 1, maxf}], #1 <= n & ]; p = Product[1 + x^f, {f, fibs}]; Coefficient[p, x, n]]],
 "LLMComment" -> "Representations as sum of distinct Fibonacci numbers (1 twice). GF: Prod(1+x^F_i). Ref: OEIS.",
 "SequenceClassification" -> "Combinatorial"
|>