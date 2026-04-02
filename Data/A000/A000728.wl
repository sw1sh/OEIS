<|
 "ID" -> "A000728",
 "FormerIDs" -> {"M3742", "N1529"},
 "Revision" -> 45,
 "LastModified" -> "Oct 02 2025 11:50:50",
 "Sequence" -> {1, -5, 5, 10, -15, -6, -5, 25, 15, -20, 9, -45, -5, 25, 20, 10, 15, 20, -50, -35, -30, 55, -50, 15, 80, 1, 50, -35, -45, -15, 5, -50, -25, -55, 85, 51, 50, 10, -40, 65, 10, -10, -115, 50, -115, -100, 85, 80, -30, 5, 20, 45, 70, 65, 45, -55, -100},
 "Name" -> "Expansion of Product_{n>=1} (1-x^n)^5.",
 "Comments" -> {},
 "References" -> {"Morris Newman, A table of the coefficients of the powers of eta(tau). Nederl. Akad. Wetensch. Proc. Ser. A. 59 = Indag. Math. 18 (1956), 204-216.", "N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"Seiichi Manyama, <a href=\"/A000728/b000728.txt\">Table of n, a(n) for n = 0..10000</a>", "Matthew Boylan, <a href=\"http://dx.doi.org/10.1016/S0022-314X(02)00037-9\">Exceptional congruences for the coefficients of certain eta-product newforms</a>, J. Number Theory 98 (2003), no. 2, 377-389. MR1955423 (2003k:11071)", "Morris Newman, <a href=\"/A000727/a000727.pdf\">A table of the coefficients of the powers of eta(tau)</a>, Nederl. Akad. Wetensch. Proc. Ser. A. 59 = Indag. Math. 18 (1956), 204-216. [Annotated scanned copy]", "Simon Plouffe, <a href=\"https://arxiv.org/abs/2509.15609\">Numbers in the base e^Pi</a>, arXiv:2509.15609 [math.NT], 2025. See p. 12/24, marked 9.", "<a href=\"/index/Pro#1mxtok\">Index entries for expansions of Product_{k >= 1} (1-x^k)^m</a>"},
 "Formulae" -> {"a(0) = 1, a(n) = -(5/n)*Sum_{k=1..n} A000203(k)*a(n-k) for n > 0. - _Seiichi Manyama_, Mar 26 2017", "G.f.: exp(-5*Sum_{k>=1} x^k/(k*(1 - x^k))). - _Ilya Gutkovskiy_, Feb 05 2018", "Empirical: Sum_{n>=0} a(n) / exp(n*Pi) = (1/4) * exp(5 * Pi / 24) * Pi^(5/4) * 2^(1/8) / Gamma(3/4)^5 = A388088. - _Simon Plouffe_, Sep 14 2025"},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A258405."},
 "Keywords" -> {"sign"},
 "Offset" -> {0, 2},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {},
 "MathematicaCode" -> {"CoefficientList[QPochhammer[x]^5 + O[x]^60, x] (* _Jean-François Alcover_, Feb 10 2016 *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {"A258405"},
 "PureFunction" -> Function[n, SeriesCoefficient[QPochhammer[x]^5, {x, 0, n}]],
 "LLMComment" -> "Coefficients of the expansion of Product_{k>=1}(1-x^k)^5; computed via QPochhammer which directly encodes the infinite product.",
 "SequenceClassification" -> "Combinatorial",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 57
|>]
|>