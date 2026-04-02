<|
 "PureFunction" -> Function[n, If[n == 0, 1, Sum[MoebiusMu[n/d]*PartitionsP[d], {d, Divisors[n]}]]],
 "LLMComment" -> "Number of partitions of n into relatively prime parts, computed via Mobius transform of the partition function PartitionsP.",
 "SequenceClassification" -> "NumberTheoretic"
|>