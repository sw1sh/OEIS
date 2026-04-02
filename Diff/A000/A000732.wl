<|
 "PureFunction" -> Function[n, Module[{t}, t[m_, 0] := If[m == 0, 1, Prime[m]]; t[m_, k_] := t[m, k] = t[m, k - 1] + t[m - 1, m - k]; t[n, n]]],
 "LLMComment" -> "Boustrophedon transform of the sequence 1,2,3,5,7,... (1 followed by primes), computed via the standard boustrophedon triangle recurrence.",
 "SequenceClassification" -> "Combinatorial"
|>