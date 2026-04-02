<|
 "PureFunction" -> Function[n, SeriesCoefficient[Exp[Sum[DivisorSum[m, (-1)^(m + #1)*EulerPhi[m/#1]*(Binomial[2*#1, #1]/(2*m)) & ]*(x^m/m), {m, 1, n}]], {x, 0, n}]],
 "LLMComment" -> "Number of different score sequences possible in an n-team round-robin tournament; translated from the PARI/Mathematica generating-function code using A145855 divisor sum.",
 "SequenceClassification" -> "Combinatorial"
|>