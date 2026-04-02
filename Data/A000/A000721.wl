<|
 "ID" -> "A000721",
 "FormerIDs" -> {"M1721", "N0683"},
 "Revision" -> 62,
 "LastModified" -> "Dec 16 2024 14:35:16",
 "Sequence" -> {1, 2, 6, 74, 169112, 39785643746726, 37126652766640082937217814348006, 558874591495497577231218517843968898077072559983411918227348931497772},
 "Name" -> "Number of NP-equivalence classes of balanced Boolean functions of n variables.",
 "Comments" -> {"These are distinct groups of Boolean functions of n variables that output an equal number of 0s and 1s across all possible inputs (balanced), and cannot be transformed into each other by negating or permuting inputs. - _Aniruddha Biswas_, Nov 12 2024"},
 "References" -> {"N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"Herman Jamke, <a href=\"/A000721/b000721.txt\">Table of n, a(n) for n = 1..10</a>", "B. Elspas, <a href=\"https://doi.org/10.1109/TEC.1960.5219832\">Self-complementary symmetry types of Boolean functions</a>, IEEE Trans. Electron. Computers, 9 (1960), 264-266.", "B. Elspas, <a href=\"/A000610/a000610.pdf\">Self-complementary symmetry types of Boolean functions</a>,  IEEE Transactions on Electronic Computers 2, no. EC-9 (1960): 264-266. [Annotated scanned copy]", "E. M. Palmer and R. W. Robinson, <a href=\"http://projecteuclid.org/euclid.pjm/1102711113\">Enumeration of self-dual configurations</a>, Pacific J. Math., 110 (1984), 203-221. [From Herman Jamke (hermanjamke(AT)fastmail.fm), Aug 21 2010]", "D. Zeilberger, <a href=\"http://www.math.rutgers.edu/~zeilberg/tokhniot/oGraphEnumeration2\">First 7 terms of the sequence of weight-enumerators enumerating equivalence classes of Boolean functions under permutation of variable and negation </a>. [From Herman Jamke (hermanjamke(AT)fastmail.fm), Aug 21 2010]", "D. Zeilberger, <a href=\"/A000721/a000721.txt\">First 7 terms of the sequence of weight-enumerators enumerating equivalence classes of Boolean functions under permutation of variable and negation</a> [Local copy]", "<a href=\"/index/Bo#Boolean\">Index entries for sequences related to Boolean functions</a>"},
 "Formulae" -> {"a(n) is asymptotic to binomial(2^n, 2^(n-1)) / ( n! * 2^n ) as n -> oo. - _Aniruddha Biswas_, Dec 16 2024"},
 "Examples" -> {"For n = 2 the a(2) = 2. Solutions are f(x,y)=x and f(x,y)=x⊕y; are two 2-variable NP-inequivalent balanced Boolean functions. - _Aniruddha Biswas_, Nov 12 2024"},
 "CrossReferences" -> {"Cf. A037293, A000370."},
 "Keywords" -> {"nonn", "nice", "easy"},
 "Offset" -> {1, 2},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"More terms from Herman Jamke (hermanjamke(AT)fastmail.fm), Aug 21 2010, Sep 05 2010"},
 "MathematicaCode" -> {},
 "MapleCode" -> {},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {"A000370", "A037293"},
 "LLMComment" -> "Counts NP-equivalence classes of balanced Boolean functions of n variables; no known closed form exists, only an asymptotic formula involving binomial coefficients divided by n!*2^n.",
 "SequenceClassification" -> "Combinatorial"
|>