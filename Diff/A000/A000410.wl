<|
 "PureFunction" -> Function[n, Count[Subsets[Range[2^n - 1], {n}], s /; Det[IntegerDigits[s, 2, n]] == 0]],
 "LLMComment" -> "Number of singular n X n rational (0,1)-matrices with distinct nonzero rows, translated from the Java enumeration of row bitmasks.",
 "SequenceClassification" -> "Combinatorial"
|>