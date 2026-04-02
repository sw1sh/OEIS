<|
 "PureFunction" -> Function[n, If[n == 0, 1, NestList[#1^2 - 3*#1 + 3 & , 4, n - 1][[-1]]]],
 "LLMComment" -> "Nonlinear recurrence a(n) = a(n-1)^2 - 3*a(n-1) + 3 with a(0)=1, a(1)=4; computed via NestList iteration of the quadratic map.",
 "SequenceClassification" -> "Recursive"
|>