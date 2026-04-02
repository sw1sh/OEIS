<|
 "PureFunction" -> Function[n, Module[{k = n, count = 0, x = 3}, While[True, If[ !MemberQ[{0, 1, 3, 5, 9, 11, 17, 29, 41}, x] && Module[{t = x}, While[Mod[t, 4] == 0, t = Quotient[t, 4]]; t =!= 2 && t =!= 6 && t =!= 14], count++; If[count == n, Return[x]]]; x++]]],
 "LLMComment" -> "Numbers that are the sum of 4 nonzero squares; implemented from the PARI membership test and enumerated to the n-th term.",
 "SequenceClassification" -> "NumberTheoretic"
|>