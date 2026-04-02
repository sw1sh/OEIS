<|
 "PureFunction" -> Function[n, Flatten[IntegerDigits /@ (2^Range[0, n])][[n + 1]]],
 "LLMComment" -> "Returns the n-th digit in the concatenation of decimal digits of successive powers of 2 (2^0, 2^1, 2^2, ...), computed by flattening IntegerDigits of powers of 2 up to a sufficient range and indexing.",
 "SequenceClassification" -> "NumberTheoretic"
|>