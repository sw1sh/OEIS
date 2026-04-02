<|
 "PureFunction" -> Function[n, Sum[MoebiusMu[n/d]*2^(d - 1), {d, Divisors[n]}]],
 "LLMComment" -> "Counts balanced binary necklaces of fundamental period 2n; computed via Mobius transform of 2^(n-1) using the formula Sum_{d|n} mu(n/d)*2^(d-1).",
 "SequenceClassification" -> "Combinatorial"
|>