<|
 "ID" -> "A000493",
 "FormerIDs" -> {},
 "Revision" -> 27,
 "LastModified" -> "Sep 08 2022 08:44:28",
 "Sequence" -> {0, 0, 0, 0, -1, -1, -1, 0, 0, 0, -1, -1, -1, 0, 0, 0, -1, -1, -1, 0, 0, 0, -1, -1, -1, -1, 0, 0, 0, -1, -1, -1, 0, 0, 0, -1, -1, -1, 0, 0, 0, -1, -1, -1, 0, 0, 0, 0, -1, -1, -1, 0, 0, 0, -1, -1, -1, 0, 0, 0, -1, -1, -1, 0, 0, 0, -1, -1, -1, -1, 0, 0, 0, -1, -1, -1, 0, 0, 0, -1, -1, -1, 0, 0},
 "Name" -> "a(n) = floor(sin(n)).",
 "Comments" -> {},
 "References" -> {},
 "Links" -> {"Robert Israel, <a href=\"/A000493/b000493.txt\">Table of n, a(n) for n = 0..10000</a>"},
 "Formulae" -> {"a(n) = -(A032615(n) mod 2). - _Robert Israel_, Jun 14 2015"},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A032615, A126564 (even bisection), A000480 (floor cos(n))."},
 "Keywords" -> {"sign", "easy"},
 "Offset" -> {0, 1},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {},
 "MathematicaCode" -> {"f[ n_ ] := Floor[ N[ Sin[ n ] ] ]", "Floor[Sin[Range[0,90]]] (* _Harvey P. Dale_, Dec 04 2012 *)"},
 "MapleCode" -> {"f := n->floor(evalf(sin(n)));"},
 "OtherCode" -> <|
 "Magma" -> {"[Floor(Sin(n)): n in [0..100]]; // _Vincenzo Librandi_, Jun 15 2015"}
|>,
 "CrossReferenceIDs" -> {"A000480", "A032615", "A126564"},
 "PureFunction" -> Function[n, Floor[Sin[n]]],
 "LLMComment" -> "Computes floor(sin(n)) for integer n; since sin(n) is always in [-1,1], the result is -1 when sin(n) < 0, and 0 otherwise.",
 "SequenceClassification" -> "Analytic",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 84
|>]
|>