<|
 "PureFunction" -> Function[n, Length[Select[IntegerPartitions[n + 0, All, Union[Table[Fibonacci[k], {k, 1, 25}]]], DeleteDuplicates[#1] === #1 & ]]],
 "LLMComment" -> "Counts representations of n as a sum of distinct Fibonacci numbers, using IntegerPartitions filtered to Fibonacci numbers with no repeats.",
 "SequenceClassification" -> "Combinatorial"
|>