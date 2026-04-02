<|
 "ID" -> "A000520",
 "FormerIDs" -> {},
 "Revision" -> 10,
 "LastModified" -> "Nov 08 2019 00:25:57",
 "Sequence" -> {0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2},
 "Name" -> "Nearest integer to log_10(n).",
 "Comments" -> {},
 "References" -> {},
 "Links" -> {"T. D. Noe, <a href=\"/A000520/b000520.txt\">Table of n, a(n) for n = 1..1000</a>"},
 "Formulae" -> {},
 "Examples" -> {},
 "CrossReferences" -> {},
 "Keywords" -> {"nonn"},
 "Offset" -> {1, 32},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {},
 "MathematicaCode" -> {"Table[Floor[Log[10, n] + 1/2], {n, 100}] (* _T. D. Noe_, Jun 20 2012 *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {},
 "PureFunction" -> Function[n, Floor[Log[10, n] + 1/2]],
 "LLMComment" -> "Computes the nearest integer to log base 10 of n, using Floor[Log10(n) + 1/2] as the rounding formula.",
 "SequenceClassification" -> "Analytic",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 87
|>]
|>