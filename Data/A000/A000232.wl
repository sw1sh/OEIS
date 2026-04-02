<|
 "ID" -> "A000232",
 "FormerIDs" -> {"M2718", "N1089"},
 "Revision" -> 43,
 "LastModified" -> "Dec 04 2025 20:24:47",
 "Sequence" -> {3, 8, 14, 14, 25, 24, 23, 22, 25, 59, 98, 97, 98, 97, 174, 176, 176, 176, 176, 291, 290, 289, 740, 874, 873, 872, 873, 872, 871, 870, 869, 868, 867, 866, 2180, 2179, 2178, 2177, 2771, 2770, 2769, 2768, 2767, 2766, 2765, 2764, 2763, 2763, 2763, 2763, 3366, 4208, 4207},
 "Name" -> "Construct a triangle as in A036262. Sequence is one less than the position of the first number larger than 2 in the n-th row (n-th difference).",
 "Comments" -> {"Related to Gilbreath conjecture.", "In particular, if a(n) > 2 for every n, then the Gilbreath conjecture is true. - _Bartlomiej Pawlik_, Nov 28 2025"},
 "References" -> {"W. Sierpiński, A Selection of Problems in the Theory of Numbers. Macmillan, NY, 1964, p. 35.", "N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"T. D. Noe, <a href=\"/A000232/b000232.txt\">Table of n, a(n) for n=1..274</a>", "Chris Caldwell, <a href=\"https://t5k.org/glossary/page.php?sort=GilbreathsConjecture\">Gilbreath's conjecture</a>", "Albert N. Debono, <a href=\"http://web.archive.org/web/20060215084642/http://www.eng.um.edu.mt/~andebo/numbers/numcom11.htm\">More on primes</a>, Numbers and Computers (11).", "R. B. Killgrove and K. E. Ralston, <a href=\"http://dx.doi.org/10.1090/S0025-5718-59-99262-2\">On a conjecture concerning the primes</a>, Math. Comp., 13 (1959), 121-122.", "Eric Weisstein's World of Mathematics, <a href=\"https://mathworld.wolfram.com/GilbreathsConjecture.html\">Gilbreath's Conjecture</a>", "<a href=\"/index/Pri#gaps\">Index entries for primes, gaps between</a>"},
 "Formulae" -> {"a(n) = A036277(n) - 1. - _T. D. Noe_, Feb 03 2007"},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A001549."},
 "Keywords" -> {"nonn"},
 "Offset" -> {1, 1},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"Edited by _Robert G. Wilson v_, Aug 18 2002", "More terms from _Jean-François Alcover_, Feb 06 2016"},
 "MathematicaCode" -> {"max = 10^4; triangle = NestList[Abs[Differences[#]] &, Prime[Range[max]], max]; a[n_] := (p = Position[triangle[[n + 1]], k_ /; k > 2, 1, 1]; If[p == {}, Nothing, p[[1, 1]] - 1]); Table[a[n], {n, 1, Sqrt[max]}] (* _Jean-François Alcover_, Feb 06 2016 *)"},
 "MapleCode" -> {"A000232 := proc(n)", "local k;", "for k from 1 do", "if A036262(n,k) > 2 then", "return k-1 ;", "end if;", "end do:", "end proc:", "seq(A000232(n),n=1..40) ; # _R. J. Mathar_, May 10 2023"},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {"A001549"},
 "LLMComment" -> "Position minus 1 of the first entry > 2 in the n-th row of the absolute prime-difference triangle; translated from the given Mathematica code with adaptive max.",
 "SequenceClassification" -> "Combinatorial",
 "PureFunction" -> Function[n, Module[{max = n + 20, triangle, p}, While[True, triangle = NestList[Abs[Differences[#1]] & , Prime[Range[max]], n]; p = Position[triangle[[n + 1]], k_ /; k > 2, 1, 1]; If[p =!= {}, Return[p[[1,1]] - 1]]; max *= 2]]]
|>