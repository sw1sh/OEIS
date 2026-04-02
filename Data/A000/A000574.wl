<|
 "ID" -> "A000574",
 "FormerIDs" -> {"M3011", "N1219"},
 "Revision" -> 90,
 "LastModified" -> "Oct 21 2025 02:40:03",
 "Sequence" -> {3, 16, 51, 126, 266, 504, 882, 1452, 2277, 3432, 5005, 7098, 9828, 13328, 17748, 23256, 30039, 38304, 48279, 60214, 74382, 91080, 110630, 133380, 159705, 190008, 224721, 264306, 309256, 360096, 417384, 481712, 553707, 634032, 723387, 822510, 932178, 1053208},
 "Name" -> "Coefficient of x^5 in expansion of (1 + x + x^2)^n.",
 "Comments" -> {"If Y is a 3-subset of an n-set X then, for n >= 7, a(n-4) is the number of 5-subsets of X having at most one element in common with Y. - _Milan Janjic_, Nov 23 2007"},
 "References" -> {"Louis Comtet, Advanced Combinatorics, Reidel, 1974, p. 78.", "N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"Vincenzo Librandi, <a href=\"/A000574/b000574.txt\">Table of n, a(n) for n = 3..1000</a>", "L. Carlitz, D. P. Roselle, and R. A. Scoville, <a href=\"http://dx.doi.org/10.1016/S0021-9800(66)80057-1\">Permutations and sequences with repetitions by number of increases</a>, J. Combin. Theory, 1 (1966), 350-374.", "Simon Plouffe, <a href=\"https://arxiv.org/abs/0911.4975\">Approximations de séries génératrices et quelques conjectures</a>, Dissertation, Université du Québec à Montréal, 1992; arXiv:0911.4975 [math.NT], 2009.", "Simon Plouffe, <a href=\"/A000051/a000051_2.pdf\">1031 Generating Functions</a>, Appendix to Thesis, Montreal, 1992.", "Eric Weisstein's World of Mathematics, <a href=\"https://mathworld.wolfram.com/TrinomialCoefficient.html\">Trinomial Coefficient</a>.", "<a href=\"/index/Rec#order_06\">Index entries for linear recurrences with constant coefficients</a>, signature (6,-15,20,-15,6,-1)."},
 "Formulae" -> {"G.f.: x^3*(3-2*x)/(1-x)^6.", "a(n) = 3*binomial(n+2,5) - 2*binomial(n+1,5).", "a(n) = A111808(n,5) for n>4. - _Reinhard Zumkeller_, Aug 17 2005", "a(n) = binomial(n+1, 4)*(n+12)/5 = 3*b(n-3)-2*b(n-4), with b(n) = binomial(n+5, 5); cf. A000389.", "a(n) = 6*a(n-1) - 15*a(n-2) + 20*a(n-3) - 15*a(n-4) + 6*a(n-5) - a(n-6). - _Vincenzo Librandi_, Jun 10 2012", "a(n) = 3*binomial(n, 3) + 4*binomial(n, 4) + binomial(n, 5). - _Vladimir Shevelev_ and _Peter J. C. Moses_, Jun 22 2012", "a(n) = GegenbauerC(N, -n, -1/2) where N = 5 if 5 < n else 2*n-5. - _Peter Luschny_, May 10 2016", "a(n) = Sum_{i=1..n-1} A000217(i)*A055998(n-1-i). - _Bruno Berselli_, Mar 05 2018", "E.g.f.: exp(x)*x^3*(60 + 20*x + x^2)/120. - _Stefano Spezia_, Jul 09 2023", "From _Amiram Eldar_, Oct 21 2025: (Start)", "Sum_{n>=3} 1/a(n) = 31200607/72144072.", "Sum_{n>=3} (-1)^(n+1)/a(n) = 1840*log(2)/143 - 622879391/72144072. (End)"},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A000389, A005581, A005712, A005714, A005715, A005716, A111808.", "Column m=5 of (1, 3) Pascal triangle A095660.", "Cf. A000217, A055998."},
 "Keywords" -> {"nonn", "easy"},
 "Offset" -> {3, 1},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"More terms from _Vladeta Jovovic_, Oct 02 2000"},
 "MathematicaCode" -> {"CoefficientList[Series[(3-2*x)/(1-x)^6,{x,0,40}],x] (* _Vincenzo Librandi_, Jun 10 2012 *)"},
 "MapleCode" -> {"A000574:=-(-3+2*z)/(z-1)**6; # conjectured by _Simon Plouffe_ in his 1992 dissertation", "seq(3*binomial(n+2,5)-2*binomial(n+1,5),n=3..100); # _Robert Israel_, Aug 04 2015", "A000574 := n -> GegenbauerC(`if`(5<n,5,2*n-5), -n, -1/2):", "seq(simplify(A000574(n)), n=3..20); # _Peter Luschny_, May 10 2016"},
 "OtherCode" -> <|
 "Magma" -> {"[3*Binomial(n+2,5)-2*Binomial(n+1,5): n in [3..50]]; // _Vincenzo Librandi_, Jun 10 2012"},
 "PARI" -> {"my(x='x+O('x^50)); Vec(x^3*(3-2*x)/(1-x)^6) \\\\ _G. C. Greubel_, Nov 22 2017"}
|>,
 "CrossReferenceIDs" -> {"A000217", "A000389", "A005581", "A005712", "A005714", "A005715", "A005716", "A055998", "A095660", "A111808"},
 "PureFunction" -> Function[n, 3*Binomial[n + 2, 5] - 2*Binomial[n + 1, 5]],
 "LLMComment" -> "Coefficient of x^5 in (1+x+x^2)^n, computed via the closed form 3*C(n+2,5) - 2*C(n+1,5) with offset starting at n=3.",
 "SequenceClassification" -> "Combinatorial",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 38
|>]
|>