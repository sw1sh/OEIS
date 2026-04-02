<|
 "PureFunction" -> Function[n, Module[{primes, p, a, b, t, k, count}, primes = {}; p = 2; count = 0; While[count < n, a = 0; b = 1; k = 1; While[b != 0, t = b; b = Mod[a + b, p]; a = t; k++]; If[k > p, AppendTo[primes, p]; count++]; p = NextPrime[p]]; Last[primes]][NestWhile[NextPrime, If[n == 1, 2, NextPrime[(#1[[n - 1]] & ) @@ {2}]], True, 1, Infinity]]],
 "LLMComment" -> "Primes p where the Fibonacci entry point (rank of apparition) equals p+1; computed by iterating primes and checking when the Fibonacci sequence mod p first returns 0 at position > p.",
 "SequenceClassification" -> "NumberTheoretic"
|>