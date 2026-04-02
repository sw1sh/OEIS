<|
 "ID" -> "A000193",
 "FormerIDs" -> {},
 "Revision" -> 19,
 "LastModified" -> "Jun 28 2024 05:26:18",
 "Sequence" -> {0, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4},
 "Name" -> "Nearest integer to log n.",
 "Comments" -> {},
 "References" -> {},
 "Links" -> {"T. D. Noe, <a href=\"/A000193/b000193.txt\">Table of n, a(n) for n=1..10000</a>"},
 "Formulae" -> {},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A000195, A004233."},
 "Keywords" -> {"nonn", "easy"},
 "Offset" -> {1, 5},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {},
 "MathematicaCode" -> {"Round[Log[Range[100]]] (* _Paolo Xausa_, Jun 28 2024 *)"},
 "MapleCode" -> {"Digits := 100; f := n->round(evalf(log(n))); [ seq(f(n), n=1..100) ];"},
 "OtherCode" -> <|
 "PARI" -> {"a(n)=round(log(n))"},
 "Haskell" -> {"a000193 = round . log . fromIntegral  -- _Reinhard Zumkeller_, Mar 17 2015"}
|>,
 "CrossReferenceIDs" -> {"A000195", "A004233"},
 "PureFunction" -> Function[n, Round[Log[n]]],
 "LLMComment" -> "Nearest integer to the natural logarithm of n, computed directly using Round and Log.",
 "SequenceClassification" -> "Analytic",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 84
|>]
|>