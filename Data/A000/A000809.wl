<|
 "ID" -> "A000809",
 "FormerIDs" -> {"M5258", "N2290"},
 "Revision" -> 34,
 "LastModified" -> "Jan 06 2024 03:59:30",
 "Sequence" -> {36, 1072, 2100736, 17592201773056, 2475880078571033228681936896, 98079714615416886934934209815610010226578261138395365376},
 "Name" -> "Number of switching networks (see Harrison reference for precise definition).",
 "Comments" -> {"The next term a(7) is too large to be displayed here."},
 "References" -> {"N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"Vincenzo Librandi, <a href=\"/A000809/b000809.txt\">Table of n, a(n) for n = 1..9</a> (shortened by _N. J. A. Sloane_, Jan 13 2019)", "M. A. Harrison, <a href=\"https://doi.org/10.1016/0016-0032(63)90456-3\">On the number of classes of switching networks</a>, J. Franklin Instit., 276 (1963), 313-327.", "<a href=\"/index/Sw#switching\">Index entries for sequences related to switching networks</a>"},
 "Formulae" -> {"a(n) = (2^(3*2^n)+(2^n-1)*2^(3*2^(n-1)))/2^n. - _Sean A. Irvine_, Jul 04 2011"},
 "Examples" -> {},
 "CrossReferences" -> {},
 "Keywords" -> {"nonn"},
 "Offset" -> {1, 1},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"More terms from _Sean A. Irvine_, Jul 03 2011"},
 "MathematicaCode" -> {"a[n_]:=(2^(3*2^n)+(2^n-1)*2^(3*2^(n-1)))/2^n;Table[a[n],{n,6}] (* _James C. McMahon_, Dec 07 2023 *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 "Magma" -> {"[(2^(3*2^n)+(2^n-1)*2^(3*2^(n-1)))/2^n: n in [1..8]]; // _Vincenzo Librandi_, Jul 04 2011"}
|>,
 "CrossReferenceIDs" -> {},
 "PureFunction" -> Function[n, (2^(3*2^n) + (2^n - 1)*2^(3*2^(n - 1)))/2^n],
 "LLMComment" -> "Counts switching networks via a closed-form formula involving powers of 2 with exponential exponents, derived from Burnside/Polya enumeration.",
 "SequenceClassification" -> "Combinatorial",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 6
|>]
|>