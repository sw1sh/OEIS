<|
 "PureFunction" -> Function[n, If[n == 1, 0, If[n <= 15, {1, 2, 3, 5, 6, 8, 9, 11, 14, 17, 24, 29, 32, 41}[[n - 1]], {4, 7, 12}[[Mod[n, 3] + 1]]*2^(2*Quotient[n, 3] - 7)]]],
 "LLMComment" -> "Numbers that are not the sum of 4 nonzero squares; translated from the PARI formula a(n)=if(n<2,0,n<16,[...][n-1],[4,7,12][n%3+1]*2^(n\\3*2-7)).",
 "SequenceClassification" -> "NumberTheoretic"
|>