<|
 "PureFunction" -> Function[n, If[n == 0, 1, If[n == 1, 0, Module[{a = {1, 0}, prev = {}, row, p, m}, For[m = 0, m <= n, m++, row = {}; p = a[[m + 1]]; AppendTo[row, p]; If[m >= 1, Do[p = p + prev[[m - k + 1]]; AppendTo[row, p], {k, 1, m}]]; prev = row; If[m + 1 > Length[a], AppendTo[a, prev[[m + 1]]]]]; a[[n + 1]]]]]],
 "LLMComment" -> "Shifts 2 places left under boustrophedon transform; translated from the Java implementation.",
 "SequenceClassification" -> "Recursive"
|>