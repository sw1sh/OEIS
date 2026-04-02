<|
 "ID" -> "A000494",
 "FormerIDs" -> {},
 "Revision" -> 16,
 "LastModified" -> "Jul 11 2025 16:54:55",
 "Sequence" -> {0, 1, 1, 0, -1, -1, 0, 1, 1, 0, -1, -1, -1, 0, 1, 1, 0, -1, -1, 0, 1, 1, 0, -1, -1, 0, 1, 1, 0, -1, -1, 0, 1, 1, 1, 0, -1, -1, 0, 1, 1, 0, -1, -1, 0, 1, 1, 0, -1, -1, 0, 1, 1, 0, -1, -1, -1, 0, 1, 1, 0, -1, -1, 0, 1, 1, 0, -1, -1, 0, 1, 1, 0, -1, -1, 0, 1, 1, 1, 0, -1, -1, 0, 1, 1, 0, -1, -1, 0, 1, 1, 0, -1},
 "Name" -> "Nearest integer to sin(n).",
 "Comments" -> {},
 "References" -> {},
 "Links" -> {"T. D. Noe, <a href=\"/A000494/b000494.txt\">Table of n, a(n) for n = 0..1000</a>"},
 "Formulae" -> {},
 "Examples" -> {},
 "CrossReferences" -> {},
 "Keywords" -> {"sign", "easy", "nice"},
 "Offset" -> {0, 1},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {},
 "MathematicaCode" -> {"Array[ Round[ Sin[ # ] // N ]&, 90, 0 ]", "Round[Sin[Range[0,100]]] (* _Harvey P. Dale_, Jul 11 2025 *)"},
 "MapleCode" -> {"f := n->round(evalf(sin(n)));"},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {},
 "PureFunction" -> Function[n, Round[Sin[n]]],
 "LLMComment" -> "Nearest integer to sin(n) where n is in radians; computed directly using Round[Sin[n]].",
 "SequenceClassification" -> "Analytic",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 93
|>]
|>