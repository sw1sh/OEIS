<|
 "PureFunction" -> Function[n, (2*n - 1)!*SeriesCoefficient[Sec[5*x]*(Sin[x] + Sin[3*x]), {x, 0, 2*n - 1}]],
 "LLMComment" -> "d(5,n)=(2n-1)![x^(2n-1)]sec(5x)(sin(x)+sin(3x)). Ref: Luschny 2021.",
 "SequenceClassification" -> "Analytic"
|>