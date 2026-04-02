<|
 "PureFunction" -> Function[n, If[n == 1, 0, Module[{m = 0}, While[Length[Select[FactorInteger[4*m + 1], Mod[First[#1], 4] == 1 & ]] == 0 || Times @@ (Last[#1] + 1 & ) /@ Select[FactorInteger[4*m + 1], Mod[First[#1], 4] == 1 & ] < n, m++]; 4*m + 1]]],
 "LLMComment" -> "Smallest number representable as a sum of two squares in at least n unordered nonnegative ways; implemented in WL from the sum-of-two-squares counting criterion consistent with the Java search code.",
 "SequenceClassification" -> "NumberTheoretic"
|>