<|
 "ID" -> "A000780",
 "FormerIDs" -> {},
 "Revision" -> 30,
 "LastModified" -> "Sep 08 2022 08:44:28",
 "Sequence" -> {1, 4, 16, 78, 456, 3120, 24480, 216720, 2136960, 23224320, 275788800, 3552595200, 49337164800, 734788454400, 11681891020800, 197458829568000, 3535951491072000, 66869236482048000, 1331693730791424000, 27856727993622528000, 610658404052336640000},
 "Name" -> "a(n) = (n+1)!/2 + (n-1)(n-1)!.",
 "Comments" -> {},
 "References" -> {},
 "Links" -> {"Vincenzo Librandi, <a href=\"/A000780/b000780.txt\">Table of n, a(n) for n = 1..200</a>", "INRIA Algorithms Project, <a href=\"http://ecs.inria.fr/services/structure?nbr=392\">Encyclopedia of Combinatorial Structures 392</a>", "J. R. Stembridge, <a href=\"http://dx.doi.org/10.1090/S0002-9947-97-01805-9\">Some combinatorial aspects of reduced words in finite Coxeter groups</a>, Trans. Amer. Math. Soc. 349 (1997), no. 4, 1285-1332."},
 "Formulae" -> {"a(n) = (n-1)!* (n^2+3*n-2)/2. - _Gary Detlefs_, May 22 2010"},
 "Examples" -> {},
 "CrossReferences" -> {},
 "Keywords" -> {"nonn"},
 "Offset" -> {1, 2},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {},
 "MathematicaCode" -> {"Table[(n + 1)!/2 + (n - 1)*(n - 1)!, {n, 40}] (* _Vladimir Joseph Stephan Orlovsky_, Feb 23 2012 *)"},
 "MapleCode" -> {"seq((n-1)!* (n^2+3*n-2)/2, n = 1..19); # _Gary Detlefs_, May 22 2010"},
 "OtherCode" -> <|
 "Magma" -> {"[Factorial(n+1)/2+(n-1)*Factorial(n-1): n in [1..25]]; // _Vincenzo Librandi_, Jun 07 2013"}
|>,
 "CrossReferenceIDs" -> {},
 "PureFunction" -> Function[n, (n + 1)!/2 + (n - 1)*(n - 1)!],
 "LLMComment" -> "Computes a(n) = (n+1)!/2 + (n-1)*(n-1)!, equivalently (n-1)!*(n^2+3n-2)/2, using the direct closed-form formula.",
 "SequenceClassification" -> "Combinatorial",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 21
|>]
|>