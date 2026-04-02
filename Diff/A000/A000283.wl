<|
 "PureFunction" -> Function[n, Module[{seq = {0, 1}}, Do[AppendTo[seq, seq[[-1]]^2 + seq[[-2]]^2], {n}]; seq[[n + 1]]]],
 "LLMComment" -> "Recurrence a(n) = a(n-1)^2 + a(n-2)^2, a(0)=0, a(1)=1.",
 "SequenceClassification" -> "Recursive"
|>