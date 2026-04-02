<|
 "PureFunction" -> Function[n, Select[Prime[Range[10000]], MatchQ[Mod[#1, 20], 3 | 9 | 11] && PrimeQ[2*#1 + 1] & ][[n]]],
 "LLMComment" -> "Returns the n-th prime p congruent to 3, 9, or 11 mod 20 such that 2p+1 is also prime (Sophie Germain-like condition); computed by filtering primes.",
 "SequenceClassification" -> "NumberTheoretic"
|>