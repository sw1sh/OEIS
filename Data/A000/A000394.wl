<|
 "ID" -> "A000394",
 "FormerIDs" -> {},
 "Revision" -> 16,
 "LastModified" -> "Jul 08 2017 01:24:35",
 "Sequence" -> {0, 1, 2, 4, 5, 7, 8, 9, 10, 11, 12, 13, 15, 16, 17, 18, 20, 23, 24, 25, 26, 27, 28, 29, 30, 32, 33, 34, 36, 37, 38, 39, 40, 41, 43, 44, 45, 46, 47, 48, 49, 50, 52, 53, 54, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 67, 68, 69, 71, 72},
 "Name" -> "Numbers of form x^2 + y^2 + 7z^2.",
 "Comments" -> {},
 "References" -> {},
 "Links" -> {},
 "Formulae" -> {},
 "Examples" -> {},
 "CrossReferences" -> {"Complement of A097633."},
 "Keywords" -> {"nonn"},
 "Offset" -> {0, 3},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {},
 "MathematicaCode" -> {"r[n_] := Reduce[n == x^2 + y^2 + 7z^2, {x, y, z}, Integers]; Reap[For[n = 0, n <= 100, n++, If[r[n] =!= False, Print[n]; Sow[n]]]][[2, 1]] (* _Jean-François Alcover_, Feb 08 2016 *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {"A097633"},
 "PureFunction" -> Function[n, Module[{found = {}}, Do[If[Reduce[k == x^2 + y^2 + 7*z^2, {x, y, z}, Integers] =!= False, AppendTo[found, k]], {k, 0, n*10}]; found[[n + 1]]]],
 "LLMComment" -> "Returns numbers representable as x^2 + y^2 + 7z^2; no simple closed form exists, so membership is checked via Reduce over integers",
 "SequenceClassification" -> "NumberTheoretic",
 "Verification" -> $Aborted
|>