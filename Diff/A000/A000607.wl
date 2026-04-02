<|
 "PureFunction" -> Function[n, SeriesCoefficient[1/Product[1 - x^Prime[k], {k, 1, PrimePi[n] + 1}], {x, 0, n}]],
 "LLMComment" -> "Counts partitions of n into prime parts using the generating function 1/Product(1-x^p) over primes p, extracting the n-th series coefficient.",
 "SequenceClassification" -> "Combinatorial"
|>