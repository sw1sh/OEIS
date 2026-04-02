<|
 "PureFunction" -> Function[n, NestList[{#1[[2]], 2^#1[[2]] + #1[[1]]} & , {0, 0}, n][[All,1]][[n + 1]]],
 "LLMComment" -> "Recurrence a(n)=2^a(n-1)+a(n-2) with a(0)=0, a(1)=0; translated from Mathematica NestList code.",
 "SequenceClassification" -> "Recursive"
|>