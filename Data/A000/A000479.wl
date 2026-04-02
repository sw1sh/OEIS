<|
 "ID" -> "A000479",
 "FormerIDs" -> {},
 "Revision" -> 52,
 "LastModified" -> "Jan 25 2026 04:00:25",
 "Sequence" -> {1, 1, 1, 2, 24, 1344, 1128960, 12198297600, 2697818265354240, 15224734061278915461120, 2750892211809148994633229926400, 19464657391668924966616671344752852992000},
 "Name" -> "Number of 1-factorizations of K_{n,n}.",
 "Comments" -> {"Also, number of Latin squares of order n with first row 1,2,...,n.", "Also number of fixed diagonal Latin squares of order n. - _Eric W. Weisstein_, Dec 18 2005", "Also maximum number of Latin squares of order n such that no two of them have all the same rows (respectively, columns). - _Rick L. Shepherd_, Mar 01 2008"},
 "References" -> {"CRC Handbook of Combinatorial Designs, 1996, p. 660.", "Denes and Keedwell, Latin Squares and Applications, Academic Press 1974."},
 "Links" -> {"B. D. McKay, A. Meynert and W. Myrvold, <a href=\"http://users.cecs.anu.edu.au/~bdm/papers/ls_final.pdf\">Small Latin Squares, Quasigroups and Loops</a>, J. Combin. Designs 15 (2007), no. 2, 98-119.", "B. D. McKay and I. M. Wanless, <a href=\"http://dx.doi.org/10.1007/s00026-005-0261-7\">On the number of Latin squares</a>, Ann. Combinat. 9 (2005) 335-344.", "Artur Schaefer, <a href=\"https://arxiv.org/abs/1602.02186\">Endomorphisms of The Hamming Graph and Related Graphs</a>, arXiv preprint arXiv:1602.02186 [math.CO], 2016.", "D. S. Stones, <a href=\"https://doi.org/10.37236/487\">The many formulas for the number of Latin rectangles</a>, Electron. J. Combin 17 (2010), A1.", "D. S. Stones and I. M. Wanless, <a href=\"http://dx.doi.org/10.1016/j.jcta.2009.03.019\">Divisors of the number of Latin rectangles</a>, J. Combin. Theory Ser. A 117 (2010), 204-215.", "E. I. Vatutin, V. S. Titov, O. S. Zaikin, S. E. Kochemazov, S. U. Valyaev, A. D. Zhuravlev, and M. O. Manzuk, <a href=\"http://evatutin.narod.ru/evatutin_co_ls_dls_9.pdf\">Using grid systems for enumerating combinatorial objects with example of diagonal Latin squares</a>, Information technologies and mathematical modeling of systems (2016), pp. 154-157. (in Russian)", "E. I. Vatutin, O. S. Zaikin, A. D. Zhuravlev, M. O. Manzyuk, S. E. Kochemazov, and V. S. Titov, <a href=\"http://ceur-ws.org/Vol-1787/486-490-paper-84.pdf\">Using grid systems for enumerating combinatorial objects on example of diagonal Latin squares</a>. CEUR Workshop proceedings. Selected Papers of the 7th International Conference Distributed Computing and Grid-technologies in Science and Education. 2017. Vol. 1787. pp. 486-490. urn:nbn:de:0074-1787-5.", "Eric Weisstein's World of Mathematics, <a href=\"https://mathworld.wolfram.com/LatinSquare.html\">Latin Square</a>", "<a href=\"/index/La#Latin\">Index entries for sequences related to Latin squares and rectangles</a>"},
 "Formulae" -> {"a(n) = A000315(n)*(n-1)! = A002860(n)/n!."},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A000315, A000528, A002860.", "See A040082 and A264603 for other versions."},
 "Keywords" -> {"nonn", "hard", "nice", "more"},
 "Offset" -> {0, 4},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"a(11) (from the McKay-Wanless article) from _Richard Bean_, Feb 17 2004"},
 "MathematicaCode" -> {},
 "MapleCode" -> {},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {"A000315", "A000528", "A002860", "A040082", "A264603"},
 "LLMComment" -> "A000479: number of 1-factorizations of K_{n,n}; Java says a(n)=A000315(n)*(n-1)!, but A000315 code is not provided here so direct WL translation is not possible from the available source alone.",
 "SequenceClassification" -> "Combinatorial",
 "PureFunction" -> Missing["NotAvailable"]
|>