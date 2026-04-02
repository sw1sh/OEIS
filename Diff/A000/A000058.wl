<|
 "PureFunction" -> Function[n, Nest[#1^2 - #1 + 1 & , 2, n]],
 "LLMComment" -> "Sylvester's sequence defined by the recurrence a(n+1) = a(n)^2 - a(n) + 1 starting with a(0) = 2.",
 "SequenceClassification" -> "Recursive"
|>