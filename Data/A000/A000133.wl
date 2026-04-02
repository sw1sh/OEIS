<|
 "ID" -> "A000133",
 "FormerIDs" -> {"M1547", "N0604"},
 "Revision" -> 29,
 "LastModified" -> "Sep 04 2020 13:49:29",
 "Sequence" -> {2, 5, 30, 2288, 67172352, 144115192303714304, 1329227995784915891206435945914040320, 226156424291633194186662080095093570364871077725232774230036394136943198208},
 "Name" -> "Number of Boolean functions of n variables.",
 "Comments" -> {"The next term (a(9)) has 152 digits. - _Harvey P. Dale_, Sep 04 2020"},
 "References" -> {"M. A. Harrison, The number of equivalence classes of Boolean functions under groups containing negation, IEEE Trans. Electron. Comput. 12 (1963), 559-561.", "M. A. Harrison, Introduction to Switching and Automata Theory. McGraw Hill, NY, 1965, p. 153.", "N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"Sean A. Irvine, <a href=\"/A000133/b000133.txt\">Table of n, a(n) for n = 1..11</a> (shortened by _N. J. A. Sloane_, Jan 13 2019)", "<a href=\"/index/Bo#Boolean\">Index entries for sequences related to Boolean functions</a>"},
 "Formulae" -> {"a(n) = (2^(2^n) + (2^n-1)*2^(2^(n-1)+1))/2^(n+1). - _Sean A. Irvine_, Sep 27 2009"},
 "Examples" -> {},
 "CrossReferences" -> {},
 "Keywords" -> {"nonn", "easy", "nice"},
 "Offset" -> {1, 1},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"More terms from _Vladeta Jovovic_, Feb 23 2000"},
 "MathematicaCode" -> {"Table[(2^(2^n)+(2^n-1)2^(2^(n-1)+1))/2^(n+1),{n,8}] (* _Harvey P. Dale_, Sep 04 2020 *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {},
 "PureFunction" -> Function[n, (2^2^n + (2^n - 1)*2^(2^(n - 1) + 1))/2^(n + 1)],
 "LLMComment" -> "Counts Boolean functions of n variables using the closed form (2^(2^n) + (2^n-1)*2^(2^(n-1)+1))/2^(n+1), derived from symmetry considerations.",
 "SequenceClassification" -> "Combinatorial",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 8
|>]
|>