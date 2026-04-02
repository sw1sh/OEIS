<|
 "ID" -> "A000329",
 "FormerIDs" -> {},
 "Revision" -> 21,
 "LastModified" -> "Nov 24 2024 10:15:55",
 "Sequence" -> {1, 2, 75, -1, -1, -2, 1, 2, 31, -1, -2, 29, 1, 5, -6, 1, 1, 3, -1, -1, -1, -1, -1, -9, 1, 1, 1, 2, -2, -35, 0, 0, -1, -1, -1, -1, -1, -1, -2, 1, 1, 1, 5, -1, -2, 4, 1, 2, -4, 0, 0, 0, -1, -1, -1, -1, -1, -1, -2, 1, 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1},
 "Name" -> "Nearest integer to b(n), where b(n) = tan(b(n-1)), b(0) = 1.",
 "Comments" -> {"We have a(11764189) = 329, from b(11764189) ~ 328.86367. This value was found using interval arithmetic with MPFR's tangent function (rounding the results downward and upward at each step), starting at an initial precision of 70000 bits. - _Matthew House_, Nov 17 2024"},
 "References" -> {},
 "Links" -> {"Matthew House, <a href=\"/A000329/b000329.txt\">Table of n, a(n) for n = 0..10000</a> (terms 0..1016 from Peter J. Taylor)", "Peter J. Taylor, <a href=\"/A000329/a000329.cs.txt\">C# program to output a b-file</a>"},
 "Formulae" -> {},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A000319."},
 "Keywords" -> {"sign"},
 "Offset" -> {0, 2},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"Terms a(71) and beyond from _Peter J. Taylor_, Nov 23 2017"},
 "MathematicaCode" -> {"Round[NestList[Tan, 1, 100]] (* _Matthew House_, Nov 17 2024 *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {"A000319"},
 "PureFunction" -> Function[n, Round[Nest[Tan, 1, n]]],
 "LLMComment" -> "Nearest integer to the n-th iterate of Tan starting from 1; computed by repeated application of Tan via Nest.",
 "SequenceClassification" -> "Analytic",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 75
|>]
|>