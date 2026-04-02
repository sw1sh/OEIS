<|
 "PureFunction" -> Function[n, Module[{a = {0, 0}}, Do[a = {Last[a], Last[a] + 2^First[a]}, {n}]; First[a]]],
 "LLMComment" -> "Computes the recurrence a(n) = a(n-1) + 2^a(n-2) with a(0)=a(1)=0 by iterating the state pair {a(k), a(k+1)} n times.",
 "SequenceClassification" -> "Recursive"
|>