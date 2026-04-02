<|
 "PureFunction" -> Function[n, Module[{s = {3}, gm = 1, p, g, k = 2}, If[n == 1, 3, While[Length[s] < n, p = Prime[k + 1]; g = p - Prime[k]; If[g > gm, AppendTo[s, p]; gm = g]; k++]; s[[n]]]]],
 "LLMComment" -> "Record gaps between primes (upper end); translated from the given Mathematica loop that appends primes when the prime gap exceeds the previous maximum.",
 "SequenceClassification" -> "NumberTheoretic"
|>