<|
 "PureFunction" -> Function[n, Select[Prime[Range[10000]], MatchQ[Mod[#1, 40], 7 | 19 | 23] && PrimeQ[(#1 - 1)/2] & ][[n]]],
 "LLMComment" -> "Returns primes p congruent to 7, 19, or 23 mod 40 where (p-1)/2 is also prime (safe primes with additional congruence condition), computed by filtering primes.",
 "SequenceClassification" -> "NumberTheoretic"
|>