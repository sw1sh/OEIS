<|
 "ID" -> "A000548",
 "FormerIDs" -> {},
 "Revision" -> 25,
 "LastModified" -> "Jun 20 2018 01:34:15",
 "Sequence" -> {1, 4, 9, 16, 36, 49, 64, 81, 121, 144, 196, 256, 324, 361, 441, 484, 529, 576, 729, 784, 961, 1024, 1089, 1296, 1444, 1764, 1849, 1936, 2116, 2209, 2304, 2401, 2916, 3136, 3249, 3481, 3844, 3969, 4096, 4356, 4489},
 "Name" -> "Squares that are not the sum of 2 nonzero squares.",
 "Comments" -> {"Squares of nonhypotenuse numbers A004144(n). - _Lekraj Beedassy_, Jul 06 2004", "A143574(a(n)) = a(n); intersection of A000290 and A143575. - _Reinhard Zumkeller_, Aug 24 2008"},
 "References" -> {},
 "Links" -> {"R. Zumkeller, <a href=\"/A000548/b000548.txt\">Table of n, a(n) for n = 1..1000</a>", "<a href=\"/index/Su#ssq\">Index entries for sequences related to sums of squares</a>"},
 "Formulae" -> {"A000290 \\ A134422. - _R. J. Mathar_, Feb 06 2011"},
 "Examples" -> {},
 "CrossReferences" -> {},
 "Keywords" -> {"nonn"},
 "Offset" -> {1, 2},
 "Author" -> "_N. J. A. Sloane_ and _J. H. Conway_",
 "Extensions" -> {},
 "MathematicaCode" -> {"okQ[n_] := n == 1 || AllTrue[FactorInteger[n][[All, 1]], Mod[#, 4] != 1& ]; A000548 = Select[Range[100], okQ]^2 (* _Jean-François Alcover_, Feb 09 2016 *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {},
 "PureFunction" -> Function[n, Select[Range[10000], Function[k, k == 1 || AllTrue[FactorInteger[k][[All,1]], Mod[#1, 4] != 1 & ]]][[n]]^2],
 "LLMComment" -> "Squares of positive integers that have no prime factor congruent to 1 mod 4; computed by filtering integers whose prime factors are all 2, 3 mod 4, or equal to 2, then squaring.",
 "SequenceClassification" -> "NumberTheoretic",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 41
|>]
|>