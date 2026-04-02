<|
 "PureFunction" -> Function[n, Module[{nmax = n + 15}, CoefficientList[Series[((7 + 5*x + 2*x^2 - 2*x^3 - 7*x^4 - 9*x^5 - 6*x^6 + x^7 + 4*x^8 + 6*x^9 + 3*x^10 + x^11 - 3*x^12 - 2*x^13 + x^14)/((1 - x)*(1 - x^2)*(1 - x^3)*(1 - x^4)*(1 - x^5)))*Product[1/(1 - x^k), {k, 1, nmax}], {x, 0, nmax}], x][[n + 1]]]],
 "LLMComment" -> "Counts bipartite partitions of n white and 5 black objects; computed via generating function as coefficient extraction using a rational prefactor times partition generating function.",
 "SequenceClassification" -> "Combinatorial"
|>