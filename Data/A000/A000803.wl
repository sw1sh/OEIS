<|
 "ID" -> "A000803",
 "FormerIDs" -> {"M4472", "N2232"},
 "Revision" -> 40,
 "LastModified" -> "Oct 11 2025 16:15:47",
 "Sequence" -> {0, 0, 8, 4, 8, 16, 24, 44, 80, 144, 264, 484, 888, 1632, 3000, 5516, 10144, 18656, 34312, 63108, 116072, 213488, 392664, 722220, 1328368, 2443248, 4493832, 8265444, 15202520, 27961792, 51429752, 94594060, 173985600, 320009408},
 "Name" -> "a(n+3) = a(n+2) + a(n+1) + a(n) - 4.",
 "Comments" -> {"This sequence and A004306 coincide from the term \"24\" onwards. This follows easily by studying the two g.f.'s. - _R. J. Mathar_ and _Andrew S. Plewe_, Dec 04 2007"},
 "References" -> {"N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"T. D. Noe, <a href=\"/A000803/b000803.txt\">Table of n, a(n) for n = 0..400</a>", "Henry Beker and Chris Mitchell, <a href=\"http://dx.doi.org/10.1137/0608029\">Permutations with restricted displacement</a>, SIAM J. Algebraic Discrete Methods 8 (1987), no. 3, 338--363. MR0897734 (89f:05009).", "N. Metropolis, M. L. Stein, P. R. Stein, <a href=\"http://dx.doi.org/10.1016/S0021-9800(69)80058-X\">Permanents of cyclic (0,1) matrices</a>, J. Combin. Theory, 7 (1969), 291-321.", "H. Minc, <a href=\"http://dx.doi.org/10.4153/CMB-1964-023-3\">Permanents of (0,1)-circulants</a>, Canad. Math. Bull., 7 (1964), 253-263.", "<a href=\"/index/Rec#order_04\">Index entries for linear recurrences with constant coefficients</a>, signature (2,0,0,-1)."},
 "Formulae" -> {"G.f.: -4x^2*(3x-2) /((x-1)(x^3+x^2+x-1)) = 2(-5x^2+1)/(x^3+x^2+x-1)-2/(x-1). - _R. J. Mathar_, Dec 04 2007", "a(0)=0, a(1)=0, a(2)=8, a(3)=4, a(n) = 2*a(n-1) - a(n-4). - _Harvey P. Dale_, Mar 25 2013"},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A000804, A000805, A004306."},
 "Keywords" -> {"nonn", "easy", "nice"},
 "Offset" -> {0, 3},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"More terms from Larry Reeves (larryr(AT)acm.org), Mar 17 2000"},
 "MathematicaCode" -> {"LinearRecurrence[{2,0,0,-1},{0,0,8,4},40] (* _Harvey P. Dale_, Mar 25 2013 *)", "nxt[{a_,b_,c_}]:={b,c,a+b+c-4}; NestList[nxt,{0,0,8},40][[;;,1]] (* _Harvey P. Dale_, Oct 11 2025 *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 "Haskell" -> {"a000803 n = a000803_list !! n\na000803_list = 0 : 0 : 8 : zipWith (+)\n(tail $ zipWith (+) (tail a000803_list) a000803_list)\n(map (subtract 4) a000803_list)\n-- _Reinhard Zumkeller_, Nov 18 2011"},
 "PARI" -> {"concat([0,0],Vec((8-12*x)/(1-2*x+x^4)+O(x^97))) \\\\ _Charles R Greathouse IV_, Nov 18 2011"}
|>,
 "CrossReferenceIDs" -> {"A000804", "A000805", "A004306"},
 "PureFunction" -> Function[n, LinearRecurrence[{2, 0, 0, -1}, {0, 0, 8, 4}, n + 1][[-1]]],
 "LLMComment" -> "Sequence defined by a(n+3)=a(n+2)+a(n+1)+a(n)-4 with initial values 0,0,8,4; computed via the equivalent linear recurrence a(n)=2a(n-1)-a(n-4).",
 "SequenceClassification" -> "Recursive",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 34
|>]
|>