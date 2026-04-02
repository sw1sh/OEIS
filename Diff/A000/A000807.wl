<|
 "PureFunction" -> Function[n, Sum[(-1)^k*Binomial[2*n, k]*BellB[k]*BellB[2*n - k], {k, 0, 2*n}]],
 "LLMComment" -> "Quadratic invariants computed via a sum involving Bell numbers (A000110) with alternating signs, derived from the e.g.f. exp(exp(x)+exp(-x)-2), where offset 0 corresponds to index n=0 giving a(0)=1.",
 "SequenceClassification" -> "Combinatorial"
|>