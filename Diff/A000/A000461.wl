<|
 "PureFunction" -> Function[n, n*((10^(n*(Floor[Log[10, n]] + 1)) - 1)/(10^(Floor[Log[10, n]] + 1) - 1))],
 "LLMComment" -> "Concatenates n with itself n times using the closed-form formula n*(10^(n*L)-1)/(10^L-1) where L=floor(log10(n))+1 is the digit length of n.",
 "SequenceClassification" -> "NumberTheoretic"
|>