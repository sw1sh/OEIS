<|
 "ID" -> "A000297",
 "FormerIDs" -> {"M3434", "N1393"},
 "Revision" -> 114,
 "LastModified" -> "Oct 25 2025 05:09:20",
 "Sequence" -> {0, 4, 12, 25, 44, 70, 104, 147, 200, 264, 340, 429, 532, 650, 784, 935, 1104, 1292, 1500, 1729, 1980, 2254, 2552, 2875, 3224, 3600, 4004, 4437, 4900, 5394, 5920, 6479, 7072, 7700, 8364, 9065, 9804, 10582, 11400, 12259, 13160, 14104, 15092, 16125, 17204},
 "Name" -> "a(n) = (n+1)*(n+3)*(n+8)/6.",
 "Comments" -> {"If Y and Z are 2-blocks of an n-set X then, for n>=4, a(n-5) is the number of (n-3)-subsets of X intersecting both Y and Z. - _Milan Janjic_, Nov 09 2007", "a(n) is the number of triangles in the Turan graph T(n, n-2) for n>3. - _Robert H Cowen_, Feb 25 2018"},
 "References" -> {"John Riordan, An Introduction to Combinatorial Analysis, Wiley, 1958, p. 150.", "N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"T. D. Noe, <a href=\"/A000297/b000297.txt\">Table of n, a(n) for n = -1..1000</a>", "Robert Cowen, <a href=\"https://doi.org/10.3888/tmj.20-6\">Improving the Kruskal-Katona Bounds for Complete Subgraphs of a Graph</a>, The Mathematica Journal, Vol. 20 (2018).", "Paul Erdős, Richard K. Guy, and J. W. Moon, <a href=\"https://doi.org/10.1112/jlms/s2-9.4.565\">On refining partitions</a>, J. London Math. Soc., 9 (1975), 565-570.", "Milan Janjić, <a href=\"https://old.pmf.unibl.org/wp-content/uploads/2017/10/enumfor.pdf\">Two Enumerative Functions</a>.", "Milan Janjić, <a href=\"https://arxiv.org/abs/1905.04465\">On Restricted Ternary Words and Insets</a>, arXiv:1905.04465 [math.CO], 2019.", "Milan Janjic and Boris Petkovic, <a href=\"https://arxiv.org/abs/1301.4550\">A Counting Function</a>, arXiv preprint arXiv:1301.4550 [math.CO], 2013. - _N. J. A. Sloane_, Feb 13 2013", "Simon Plouffe, <a href=\"https://arxiv.org/abs/0911.4975\">Approximations de séries génératrices et quelques conjectures</a>, Dissertation, Université du Québec à Montréal, 1992; arXiv:0911.4975 [math.NT], 2009.", "Simon Plouffe, <a href=\"/A000051/a000051_2.pdf\">1031 Generating Functions</a>, Appendix to Thesis, Montreal, 1992.", "April Scott, Tom Delaney, and V. E. Hoggatt, Jr., <a href=\"https://www.fq.math.ca/Scanned/15-3/scott.pdf\">The tribonacci sequence</a>, Fib. Quart., 15 (1977), 193-200.", "<a href=\"/index/Rec#order_04\">Index entries for linear recurrences with constant coefficients</a>, signature (4,-6,4,-1)."},
 "Formulae" -> {"G.f.: (2-x)^2 / (1-x)^4.", "a(n) = Sum_{k=3..n} n*(k+1)/3, n>=2. - _Zerinvary Lajos_, Jan 29 2008", "G.f.: 2*x*W(0), where W(k) = 1 + 1/( 1 - x*(k+2)*(k+4)*(k+9)/(x*(k+2)*(k+4)*(k+9) + (k+1)*(k+3)*(k+8)/W(k+1)) ); (continued fraction). - _Sergei N. Gladkovskii_, Aug 24 2013", "With offset 3, for n>3, a(n) = 4 binomial(n-2,2) + binomial(n-3,3), comprising the fourth column of A267633. - _Tom Copeland_, Jan 25 2016", "From _Bob Selcoe_, Apr 02 2016 (Start):", "a(n) = A000292(n+3) - 2n - 6.", "a(n) = a(n-1) + (n^2 + 7n + 8)/2. (End)", "From _Amiram Eldar_, Oct 25 2025: (Start)", "Sum_{n>=0} 1/a(n) = 558/1225.", "Sum_{n>=0} (-1)^n/a(n) = 527/1225 - 12*log(2)/35. (End)"},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A000292."},
 "Keywords" -> {"nonn", "easy"},
 "Offset" -> {-1, 2},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {},
 "MathematicaCode" -> {"Table[(n + 1)*(n + 3)*(n + 8)/6, {n, -1, 100}]", "CoefficientList[Series[x (2 - x)^2 / (1 - x)^4, {x, 0, 50}], x] (* _Vincenzo Librandi_, Oct 31 2018 *)", "LinearRecurrence[{4,-6,4,-1},{0,4,12,25},50] (* _Harvey P. Dale_, Dec 04 2024 *)"},
 "MapleCode" -> {"A000297:=(z-2)**2/(z-1)**4; # _Simon Plouffe_ in his 1992 dissertation"},
 "OtherCode" -> <|
 "PARI" -> {"a(n) = (n+1)*(n+3)*(n+8)/6; \\\\ _Altug Alkan_, Jan 10 2015"},
 "GAP" -> {"List([-1..45], n->(n+1)*(n+3)*(n+8)/6); # _Muniru A Asiru_, Mar 11 2018"},
 "Magma" -> {"[(n+1)*(n+3)*(n+8)/6: n in [-1..50]]; // _Vincenzo Librandi_, Oct 31 2018"},
 "Python" -> {"def A000297_gen():  # generator of terms\na, b, c = 0, 4, 4\nwhile True:\nyield a\na, b, c = a+b, b+c, c+1\nit = A000297_gen()\nA000297_list = [next(it) for _ in range(50)]  # _Cole Dykstra_, Aug 05 2022"}
|>,
 "CrossReferenceIDs" -> {"A000292"},
 "PureFunction" -> Function[n, (n + 1)*(n + 3)*((n + 8)/6)],
 "LLMComment" -> "Computes a(n) = (n+1)(n+3)(n+8)/6 directly as a closed-form cubic polynomial, with offset -1.",
 "SequenceClassification" -> "Arithmetic",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 45
|>]
|>