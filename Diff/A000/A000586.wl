<|
 "PureFunction" -> Function[n, With[{primes = Select[Range[2, n], PrimeQ]}, Length[Select[IntegerPartitions[n, All, primes], Length[#1] == Length[DeleteDuplicates[#1]] & ]]]],
 "LLMComment" -> "Counts partitions of n into distinct primes by enumerating integer partitions using only primes with no repeats; no simple closed form exists so a direct combinatorial computation is used.",
 "SequenceClassification" -> "Combinatorial"
|>