<|
 "PureFunction" -> Function[n, Module[{nmax = n + 10}, Coefficient[Series[((5 + 2*x - 3*x^3 - 5*x^4 - x^5 + 3*x^7 + x^8 - x^9)/((1 - x)*(1 - x^2)*(1 - x^3)*(1 - x^4)))*Product[1/(1 - x^k), {k, 1, nmax}], {x, 0, nmax}], x, n]]],
 "LLMComment" -> "Counts bipartite partitions of n white and 4 black objects; computed via generating function using a rational factor times the partition generating function.",
 "SequenceClassification" -> "Combinatorial"
|>