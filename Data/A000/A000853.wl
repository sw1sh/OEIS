<|
 "ID" -> "A000853",
 "FormerIDs" -> {"M3054", "N1238"},
 "Revision" -> 35,
 "LastModified" -> "Sep 08 2022 08:44:28",
 "Sequence" -> {3, 18, 1200, 33601536, 72057597192044544, 664613997892457950142846397346480128, 113078212145816597093331040047546785266841516594958545044409945396273479680},
 "Name" -> "Number of n-input 2-output switching networks under action of complementing group C(2,n) on inputs and S(2) and C(2,2) on outputs.",
 "Comments" -> {},
 "References" -> {"M. A. Harrison, On the number of classes of switching networks, J. Franklin Instit., 276 (1963), 313-327.", "N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"Vincenzo Librandi, <a href=\"/A000853/b000853.txt\">Table of n, a(n) for n = 1..10</a>", "<a href=\"/index/Sw#switching\">Index entries for sequences related to switching networks</a>"},
 "Formulae" -> {"a(n) = (4^(2^n)+6*(2^n-1)*4^(2^(n-1))+2^(2^n+1))/2^(n+3). - _Sean A. Irvine_, Aug 11 2011"},
 "Examples" -> {},
 "CrossReferences" -> {},
 "Keywords" -> {"nonn", "easy"},
 "Offset" -> {1, 1},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"More terms from _Sean A. Irvine_, Aug 10 2011"},
 "MathematicaCode" -> {},
 "MapleCode" -> {"A000853:=n->(4^(2^n)+6*(2^n-1)*4^(2^(n-1))+2^(2^n+1))/2^(n+3): seq(A000853(n), n=1..8); # _Wesley Ivan Hurt_, May 03 2017"},
 "OtherCode" -> <|
 "Magma" -> {"[(4^(2^n)+6*(2^n-1)*4^(2^(n-1))+2^(2^n+1))/2^(n+3): n in [1..12]]; // _Vincenzo Librandi_, Aug 11 2011"}
|>,
 "CrossReferenceIDs" -> {},
 "PureFunction" -> Function[n, (4^2^n + 6*(2^n - 1)*4^2^(n - 1) + 2^(2^n + 1))/2^(n + 3)],
 "LLMComment" -> "Counts n-input 2-output switching networks under complementing/symmetric group actions; uses the closed-form formula involving powers of 2 and 4.",
 "SequenceClassification" -> "Combinatorial",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 7
|>]
|>