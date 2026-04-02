<|
 "ID" -> "A000480",
 "FormerIDs" -> {},
 "Revision" -> 18,
 "LastModified" -> "Sep 08 2022 08:44:28",
 "Sequence" -> {1, 0, -1, -1, -1, 0, 0, 0, -1, -1, -1, 0, 0, 0, 0, -1, -1, -1, 0, 0, 0, -1, -1, -1, 0, 0, 0, -1, -1, -1, 0, 0, 0, -1, -1, -1, -1, 0, 0, 0, -1, -1, -1, 0, 0, 0, -1, -1, -1, 0, 0, 0, -1, -1, -1, 0, 0, 0, 0, -1, -1, -1, 0, 0, 0, -1, -1, -1, 0, 0, 0, -1, -1, -1, 0, 0, 0, -1, -1, -1},
 "Name" -> "a(n) = floor(cos(n)).",
 "Comments" -> {},
 "References" -> {},
 "Links" -> {},
 "Formulae" -> {},
 "Examples" -> {},
 "CrossReferences" -> {},
 "Keywords" -> {"sign", "easy"},
 "Offset" -> {0, 1},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {},
 "MathematicaCode" -> {"Table[Floor[Cos[n]], {n, 0, 100}]"},
 "MapleCode" -> {"f := n->floor(evalf(cos(n)));"},
 "OtherCode" -> <|
 "Magma" -> {"[Floor(Cos(n)): n in [0..100]]; // _Wesley Ivan Hurt_, Apr 21 2021"}
|>,
 "CrossReferenceIDs" -> {},
 "PureFunction" -> Function[n, Floor[Cos[n]]],
 "LLMComment" -> "Computes floor(cos(n)) for non-negative integer n (radians); directly applies the floor function to the cosine of n.",
 "SequenceClassification" -> "Analytic",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 80
|>]
|>