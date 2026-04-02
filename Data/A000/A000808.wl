<|
 "ID" -> "A000808",
 "FormerIDs" -> {"M4726", "N2020"},
 "Revision" -> 38,
 "LastModified" -> "Dec 07 2023 14:52:53",
 "Sequence" -> {10, 76, 8416, 268496896, 576460756464173056, 5316911983139663509773741938679218176, 904625697166532776746648320380374280441295666129685538275829368373028847616},
 "Name" -> "Number of switching networks (see Harrison reference for precise definition).",
 "Comments" -> {"The next term a(8) is too large to be displayed here."},
 "References" -> {"N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"Vincenzo Librandi, <a href=\"/A000808/b000808.txt\">Table of n, a(n) for n = 1..12</a>", "M. A. Harrison, <a href=\"https://doi.org/10.1016/0016-0032(63)90456-3\">On the number of classes of switching networks</a>, J. Franklin Instit., 276 (1963), 313-327.", "INRIA Algorithms Project, <a href=\"http://ecs.inria.fr/services/structure?nbr=49\">Encyclopedia of Combinatorial Structures 49</a>", "INRIA Algorithms Project, <a href=\"http://ecs.inria.fr/services/structure?nbr=51\">Encyclopedia of Combinatorial Structures 51</a>", "<a href=\"/index/Sw#switching\">Index entries for sequences related to switching networks</a>"},
 "Formulae" -> {"a(n) = (2^(2^(n+1)) + (2^n-1)*2^(2^n))/2^n. - _Sean A. Irvine_, Jul 04 2011"},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A000079, A001146."},
 "Keywords" -> {"nonn"},
 "Offset" -> {1, 1},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"More terms from _Sean A. Irvine_, Jul 03 2011"},
 "MathematicaCode" -> {"a[n_]:=(2^(2^(n+1))+(2^n-1)*2^(2^n))/2^n;Table[a[n],{n,7}] (* _James C. McMahon_, Dec 07 2023 *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 "Magma" -> {"[(2^(2^(n+1))+(2^n-1)*2^(2^n))/2^n: n in [1..8]]; // _Vincenzo Librandi_, Jul 04 2011"}
|>,
 "CrossReferenceIDs" -> {"A000079", "A001146"},
 "PureFunction" -> Function[n, (2^2^(n + 1) + (2^n - 1)*2^2^n)/2^n],
 "LLMComment" -> "Counts switching networks using the closed form a(n) = (2^(2^(n+1)) + (2^n-1)*2^(2^n))/2^n, which grows doubly exponentially.",
 "SequenceClassification" -> "Combinatorial",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 7
|>]
|>