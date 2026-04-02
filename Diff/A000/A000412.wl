<|
 "PureFunction" -> Function[n, Module[{nmax = n + 10}, SeriesCoefficient[Series[((3 + x - x^2 - 2*x^3 - x^4 + x^5)/((1 - x)*(1 - x^2)*(1 - x^3)))*Product[1/(1 - x^k), {k, 1, nmax}], {x, 0, n}], n]]],
 "LLMComment" -> "Counts bipartite partitions of n white and 3 black objects; computed via generating function with a rational factor times the partition generating function.",
 "SequenceClassification" -> "Combinatorial"
|>