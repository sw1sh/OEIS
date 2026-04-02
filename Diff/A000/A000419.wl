<|
 "PureFunction" -> Function[n, Select[Range[10000], SquaresR[3, #1] > 0 && SquaresR[2, #1] == 0 & ][[n]]],
 "LLMComment" -> "Numbers that are sums of exactly 3 nonzero squares (not fewer); computed by selecting integers where SquaresR[3,n]>0 but SquaresR[2,n]=0, finding the nth such number.",
 "SequenceClassification" -> "NumberTheoretic"
|>