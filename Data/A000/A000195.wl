<|
 "ID" -> "A000195",
 "FormerIDs" -> {},
 "Revision" -> 40,
 "LastModified" -> "Aug 28 2024 04:25:28",
 "Sequence" -> {0, 0, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 3, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4},
 "Name" -> "a(n) = floor(log(n)).",
 "Comments" -> {"Equals A004233(n) - 1 for n > 1.", "Does not satisfy Benford's law [Whyman et al., 2016] - _N. J. A. Sloane_, Feb 12 2017"},
 "References" -> {},
 "Links" -> {"T. D. Noe, <a href=\"/A000195/b000195.txt\">Table of n, a(n) for n=1..10000</a>", "G. Whyman, N. Ohtori, E. Shulzinger, and Ed. Bormashenko, <a href=\"https://doi.org/10.1016/j.physa.2016.06.054\">Revisiting the Benford law: When the Benford-like distribution of leading digits in sets of numerical data is expectable?</a>, Physica A: Statistical Mechanics and its Applications, 461, 595-601 (2016).", "<a href=\"/index/Be#Benford\">Index entries for sequences related to Benford's law</a>"},
 "Formulae" -> {"Conjecture: a(n) = floor(3*n^2*(n^(1/(3*n^2))-1)), checked for n <= 10^6. - _Joseph M. Shunia_, Aug 02 2024"},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A000193 (nearest integer to log(n)), A004233.", "Cf. A000523."},
 "Keywords" -> {"nonn", "easy"},
 "Offset" -> {1, 8},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {},
 "MathematicaCode" -> {"Floor@ Log@ Range@ 105 (* _Michael De Vlieger_, Aug 21 2017 *)"},
 "MapleCode" -> {"Digits := 100; f := n->floor(evalf(log(n))); [ seq(f(n), n=1..100) ];"},
 "OtherCode" -> <|
 "PARI" -> {"a(n)=floor(log(n))"},
 "Haskell" -> {"a000195 = floor . log . fromIntegral  -- _Reinhard Zumkeller_, Mar 17 2015"}
|>,
 "CrossReferenceIDs" -> {"A000193", "A000523", "A004233"},
 "PureFunction" -> Function[n, Floor[Log[n]]],
 "LLMComment" -> "Computes floor of natural log of n using direct floor and log functions.",
 "SequenceClassification" -> "Analytic",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 84
|>]
|>