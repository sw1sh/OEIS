<|
 "PureFunction" -> Function[n, If[n == 1, 3, Module[{pn = Prime[n], k = 1, an, leastNonRes}, leastNonRes[p_] := Module[{q = 2}, While[JacobiSymbol[q, p] == 1, q = NextPrime[q]]; q]; While[True, an = Prime[k]; If[pn == leastNonRes[an], Return[an]]; k++]]]],
 "LLMComment" -> "Least prime q such that the n-th prime is the least quadratic nonresidue modulo q; translated directly from the given Mathematica code.",
 "SequenceClassification" -> "NumberTheoretic"
|>