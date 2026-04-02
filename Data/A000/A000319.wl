<|
 "ID" -> "A000319",
 "FormerIDs" -> {},
 "Revision" -> 47,
 "LastModified" -> "Mar 18 2025 01:39:11",
 "Sequence" -> {1, 1, 74, -1, -2, -3, 0, 1, 30, -2, -2, 29, 1, 4, -6, 0, 1, 2, -1, -1, -1, -1, -2, -9, 0, 0, 1, 2, -2, -35, -1, -1, -1, -1, -1, -1, -1, -2, -3, 0, 0, 1, 5, -2, -2, 3, 1, 1, -4, -1, -1, -1, -1, -1, -1, -1, -1, -2, -3, 1, 2, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, -2, -3, 0, 1, 2, -1, -2, -21, -7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0},
 "Name" -> "a(n) = floor(b(n)), where b(n) = tan(b(n-1)), b(0)=1.",
 "Comments" -> {"Using 3000-digit precision, interval arithmetic provides an efficient method of computing over 2000000 terms of this sequence. The iteration is stopped when an interval contains an integer. So far, no term equals 319. - _T. D. Noe_, Mar 07 2008", "The question whether 319 occurs is relevant for sequences A053169 and A053873. - _Antti Karttunen_ and _M. F. Hasler_, Mar 01 2025"},
 "References" -> {},
 "Links" -> {"T. D. Noe, <a href=\"/A000319/b000319.txt\">Table of n, a(n) for n = 0..10000</a>", "Tim Peters, <a href=\"/A000319/a000319.csv.txt\">CSV table of a(n) for n = 0..7366317 in \"value,count\" format</a>"},
 "Formulae" -> {},
 "Examples" -> {"From _José María Grau Ribas_, Apr 13 2010: (Start)", "For n=2, tan(tan(1)) = 74.68... (A085665), so a(2)=74.", "For n=3, tan(tan(tan(1))) = -0.8635... (A085666), so a(3)=-1. (End)"},
 "CrossReferences" -> {"See A381230 (resp. A381231) for when n (resp. -n) appears.", "Cf. A053169, A053873, A085665, A085666.", "Cf. A000329 (with round)."},
 "Keywords" -> {"sign"},
 "Offset" -> {0, 3},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {},
 "MathematicaCode" -> {"Floor[Table[Nest[Tan, 1, n], {n, 1, 200}]] (* _José María Grau Ribas_, Apr 13 2010 *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {"A000329", "A053169", "A053873", "A085665", "A085666", "A381230", "A381231"},
 "PureFunction" -> Function[n, Floor[Nest[Tan, 1., n]]],
 "LLMComment" -> "Computes floor(tan iterated n times starting from 1); uses Nest to repeatedly apply Tan and then takes the floor.",
 "SequenceClassification" -> "Analytic",
 "Verification" -> Failure["VerificationFailed", <|
 "TestedTerms" -> 103,
 "Errors" -> {"a(14) expected -6 got -9", "a(16) expected 1 got 0", "a(17) expected 2 got 0", "a(18) expected -1 got 0", "a(19) expected -1 got 1", "a(20) expected -1 got 2", "a(23) expected -9 got -5", "a(24) expected 0 got -4", "a(26) expected 1 got 0", "a(27) expected 2 got 0"}
|>]
|>