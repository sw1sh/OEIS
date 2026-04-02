<|
 "PureFunction" -> Function[n, Coefficient[Expand[Product[Sum[x^k, {k, 0, m - 1}], {m, 1, n}]], x^Floor[n*((n - 1)/4)]]],
 "LLMComment" -> "Kendall-Mann numbers; translated from the Mathematica formula using the coefficient at x^Floor[n(n-1)/4] of Product[Sum[x^k,{k,0,m-1}],{m,1,n}].",
 "SequenceClassification" -> "Combinatorial"
|>