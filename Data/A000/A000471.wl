<|
 "ID" -> "A000471",
 "FormerIDs" -> {},
 "Revision" -> 17,
 "LastModified" -> "Mar 04 2016 11:21:00",
 "Sequence" -> {0, 1, 3, 10, 27, 74, 201, 548, 1490, 4051, 11013, 29937, 81377, 221206, 601302, 1634508, 4443055, 12077476, 32829984, 89241150, 242582597, 659407867, 1792456423, 4872401723, 13244561064, 36002449668, 97864804714, 266024120300, 723128532145, 1965667148572},
 "Name" -> "a(n) = floor(sinh(n)).",
 "Comments" -> {},
 "References" -> {},
 "Links" -> {"T. D. Noe, <a href=\"/A000471/b000471.txt\">Table of n, a(n) for n = 0..200</a>"},
 "Formulae" -> {"a(n) = floor(e^n/2). - _Bruno Berselli_, Mar 04 2016"},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A000501, A001113."},
 "Keywords" -> {"nonn"},
 "Offset" -> {0, 3},
 "Author" -> "_Simon Plouffe_",
 "Extensions" -> {"More terms from _Stefan Steinerberger_, Apr 15 2006"},
 "MathematicaCode" -> {"Table[Floor[Sinh[n]], {n, 0, 50}] (* _Stefan Steinerberger_, Apr 15 2006 *)", "Table[Floor[E^n/2], {n, 0, 30}] (* _Bruno Berselli_, Mar 04 2016 *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {"A000501", "A001113"},
 "PureFunction" -> Function[n, Floor[Sinh[n]]],
 "LLMComment" -> "Computes floor(sinh(n)) directly using the built-in Sinh function and Floor.",
 "SequenceClassification" -> "Analytic",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 30
|>]
|>