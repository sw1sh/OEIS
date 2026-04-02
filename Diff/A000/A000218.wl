<|
 "PureFunction" -> Function[n, NestList[Total[IntegerDigits[#1]^2] & , 3, n - 1][[-1]]],
 "LLMComment" -> "Sequence starting at 3 where each term is the sum of squares of digits of the previous term; computed by iterating the digit-square-sum map n-1 times starting from 3.",
 "SequenceClassification" -> "Recursive"
|>