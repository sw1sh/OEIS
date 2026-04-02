<|
 "ID" -> "A000854",
 "FormerIDs" -> {"M3687", "N1506"},
 "Revision" -> 34,
 "LastModified" -> "Jan 17 2025 12:09:40",
 "Sequence" -> {4, 51, 46218, 366543984720, 51580835042395388382652416, 2043327387821185145142410066588796212566159639921557504},
 "Name" -> "Number of n-input 3-output switching networks under action of complementing group C(2,n) on inputs and S(3) and C(2,3) on outputs.",
 "Comments" -> {},
 "References" -> {"M. A. Harrison, On the number of classes of switching networks, J. Franklin Instit., 276 (1963), 313-327.", "N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"Vincenzo Librandi, <a href=\"/A000854/b000854.txt\">Table of n, a(n) for n = 1..10</a>", "<a href=\"/index/Sw#switching\">Index entries for sequences related to switching networks</a>"},
 "Formulae" -> {"a(n) = (1/48)*(8^(2^n) + 20*(2^n-1)*8^(2^(n-1)) + 8*2^(2^n) + 16*(2^n-1)*2^(2^(n-1)) + 6*4^(2^n))/(2^n). - _Sean A. Irvine_, Aug 11 2011"},
 "Examples" -> {},
 "CrossReferences" -> {},
 "Keywords" -> {"nonn"},
 "Offset" -> {1, 1},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"More terms from _Sean A. Irvine_, Aug 10 2011"},
 "MathematicaCode" -> {},
 "MapleCode" -> {},
 "OtherCode" -> <|
 "Magma" -> {"[1/48*(8^(2^n)+20*(2^n-1)*8^(2^(n-1))+8*2^(2^n)+16*(2^n-1)*2^(2^(n-1))+6*4^(2^n))/(2^n): n in [1..12]]; // _Vincenzo Librandi_, Aug 11 2011"}
|>,
 "CrossReferenceIDs" -> {},
 "PureFunction" -> Function[n, (8^2^n + 20*(2^n - 1)*8^2^(n - 1) + 8*2^2^n + 16*(2^n - 1)*2^2^(n - 1) + 6*4^2^n)/(48*2^n)],
 "LLMComment" -> "Counts n-input 3-output switching networks under complementing and symmetric group actions, computed via Burnside's lemma closed form.",
 "SequenceClassification" -> "Combinatorial",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 6
|>]
|>