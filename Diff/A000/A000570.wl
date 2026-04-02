<|
 "PureFunction" -> Function[n, LinearRecurrence[{1, 0, 1, 1, 1}, {1, 1, 2, 4, 7}, n][[n]]],
 "LLMComment" -> "Counts tournaments on n nodes determined by their score vectors, computed via the linear recurrence a(n) = a(n-1) + a(n-3) + a(n-4) + a(n-5) with initial values {1,1,2,4,7}.",
 "SequenceClassification" -> "Combinatorial"
|>