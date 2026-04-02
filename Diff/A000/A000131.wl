<|
 "PureFunction" -> Function[n, Module[{catalan = Function[x, With[{c = Binomial[2*x, x]/(x + 1)}, If[IntegerQ[x] && x >= 0, c, 0]]]}, (catalan[n - 2] - (n/2)*catalan[n/2 - 1] - n*catalan[Floor[n/2] - 1] - (n/3)*catalan[n/3 - 1] + n*catalan[n/4 - 1] + n*catalan[n/6 - 1])/(2*n)]],
 "LLMComment" -> "Counts asymmetrical dissections of an n-gon using a closed-form formula involving Catalan numbers, where Catalan(x) is 0 for non-integer x, derived from Guy's 1958 paper.",
 "SequenceClassification" -> "Combinatorial"
|>