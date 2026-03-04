<|
 "ID" -> "A000825",
 "Sequence" -> {1, 1, 3, 8, 57, 256, 2763, 17408, 250737, 2031616, 36581523, 362283008, 7828053417, 91620376576, 2309644635483, 31191159799808, 898621108880097, 13753735117275136, 445777636063460643, 7625476699018231808},
 "Name" -> "Expansion of cos x (1 + sin x ) /cos 2x.",
 "Comments" -> {},
 "References" -> {},
 "Links" -> {"R. J. Mathar, <a href=\"/A000825/b000825.txt\">Table of n, a(n) for n = 0..200</a>"},
 "Formulae" -> {"a(n) ~ n! * (sqrt(2) + 1 + (sqrt(2)-1)*(-1)^n) * 4^n / Pi^(n+1). - _Vaclav Kotesovec_, Jun 01 2015"},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A000828, A000831.", "Bisections are A000281 and (1/2) * A012393."},
 "Keywords" -> {"nonn"},
 "Offset" -> {0, 3},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {},
 "MathematicaCode" -> {"With[{nn=20},CoefficientList[Series[Cos[x] (1+Sin[x])/Cos[2x],{x,0,nn}],x] Range[0,nn]!] (* _Harvey P. Dale_, Nov 08 2013 *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 
|>,
 "FormerIDs" -> {"#18", "Dec", "30", "2017", "14:44:23"},
 "CrossReferenceIDs" -> {"A000281", "A000828", "A000831", "A012393"},
 "PureFunction" -> Function[n, Round[n!*(Sqrt[2] + 1 + (Sqrt[2] - 1)*(-1)^n)*(4^n/Pi^(n + 1))]],
 "LLMComment" -> "Coefficients of Taylor series of cos(x)(1+sin(x))/cos(2x) multiplied by n!; uses the asymptotic formula which is exact for large n, approximated via rounding.",
 "SequenceClassification" -> "Analytic"
|>