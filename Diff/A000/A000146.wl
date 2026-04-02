<|
 "PureFunction" -> Function[n, BernoulliB[2*n] + Total[1/Select[Prime /@ Range[n + 1], Divisible[2*n, #1 - 1] & ]]],
 "LLMComment" -> "Computes the integer part of the von Staudt-Clausen representation of Bernoulli numbers B(2n) by adding back the sum of reciprocals of primes p where (p-1)|2n, yielding an integer.",
 "SequenceClassification" -> "NumberTheoretic"
|>