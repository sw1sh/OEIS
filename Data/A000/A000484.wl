<|
 "ID" -> "A000484",
 "FormerIDs" -> {},
 "Revision" -> 20,
 "LastModified" -> "Aug 28 2016 18:23:32",
 "Sequence" -> {1, 1, 0, -1, -1, 0, 1, 1, 0, -1, -1, 0, 1, 1, 0, -1, -1, 0, 1, 1, 0, -1, -1, -1, 0, 1, 1, 0, -1, -1, 0, 1, 1, 0, -1, -1, 0, 1, 1, 0, -1, -1, 0, 1, 1, 1, 0, -1, -1, 0, 1, 1, 0, -1, -1, 0, 1, 1, 0, -1, -1, 0, 1, 1, 0, -1, -1, -1, 0, 1, 1, 0, -1, -1, 0, 1, 1, 0, -1, -1, 0, 1, 1, 0},
 "Name" -> "a(n) = round(cos(n)).",
 "Comments" -> {},
 "References" -> {},
 "Links" -> {"T. D. Noe, <a href=\"/A000484/b000484.txt\">Table of n, a(n) for n = 0..1000</a>"},
 "Formulae" -> {},
 "Examples" -> {},
 "CrossReferences" -> {},
 "Keywords" -> {"sign", "easy"},
 "Offset" -> {0, 1},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {},
 "MathematicaCode" -> {"Array[ Round[ Cos[ # ] // N ]&, 90, 0 ]"},
 "MapleCode" -> {"f := n->round(evalf(cos(n)));"},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {},
 "PureFunction" -> Function[n, Round[Cos[n]]],
 "LLMComment" -> "Computes Round(cos(n)) for non-negative integers n; uses direct evaluation of cosine followed by rounding.",
 "SequenceClassification" -> "Analytic",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 84
|>]
|>