<|
 "ID" -> "A000004",
 "Sequence" -> {0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0},
 "Name" -> "The zero sequence.",
 "Comments" -> {},
 "References" -> {},
 "Links" -> {"N. J. A. Sloane, <a href=\"/A000004/b000004.txt\">Table of n, a(n) for n = 0..1000</a> [Useful when <a href=\"/plot2.html\">plotting one sequence against another</a>.]", "Luis Manuel Rivera, <a href=\"https://arxiv.org/abs/1406.3081\">Integer sequences and k-commuting permutations</a>, arXiv preprint arXiv:1406.3081 [math.CO], 2014-2015.", "N. J. A. Sloane, <a href=\"https://arxiv.org/abs/2301.03149\">\"A Handbook of Integer Sequences\" Fifty Years Later</a>, arXiv:2301.03149 [math.NT], 2023, p. 10.", "<a href=\"/index/Ch#char_fns\">Index entries for characteristic functions</a>", "<a href=\"/index/Cor#core\">Index entries for \"core\" sequences</a>", "<a href=\"/index/Rec#order_01\">Index entries for linear recurrences with constant coefficients</a>, signature (1).", "<a href=\"/index/Fi#FIXEDPOINTS\">Index entries for sequences that are fixed points of mappings</a>"},
 "Formulae" -> {"a(n) = 0 for all integer n."},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A000012 (all 1's), A007395 (all 2's), A010701 (all 3's).", "Cf. A000007(n) = 0^n: characteristic function of {0}."},
 "Keywords" -> {"core", "easy", "nonn", "mult"},
 "Offset" -> {0, 1},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {},
 "MathematicaCode" -> {"a[ n_] := 0;", "Table[0, {n, 100}] (* _Matthew House_, Jul 14 2015 *)", "LinearRecurrence[{1},{0},102] (* _Ray Chandler_, Jul 15 2015 *)"},
 "MapleCode" -> {"A000004 := n->0;"},
 "OtherCode" -> <|
 "Magma" -> {"[ 0 : n in [0..100]];"},
 "PARI" -> {"vector(100,n,0)"},
 "R" -> {"rep(0,100)"},
 "Haskell" -> {"a000004 = const 0\na000004_list = repeat 0  -- _Reinhard Zumkeller_, May 07 2012"},
 "Python" -> {"print([0 for n in range(102)]) # _Michael S. Branicky_, Apr 04 2022"}
|>,
 "FormerIDs" -> {"M0000", "#129", "Nov", "05", "2025", "15:21:36"},
 "CrossReferenceIDs" -> {"A000007", "A000012", "A007395", "A010701"},
 "FormattedWLCode" -> {"Null", "{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}", "{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}"},
 "PureFunction" -> "Function[n, 0]"
|>