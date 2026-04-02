<|
 "ID" -> "A000730",
 "FormerIDs" -> {"M4347", "N1821"},
 "Revision" -> 44,
 "LastModified" -> "Oct 02 2025 11:51:04",
 "Sequence" -> {1, -7, 14, 7, -49, 21, 35, 41, -49, -133, 98, -21, 126, 112, -176, -105, -126, 140, -35, 147, 259, 98, -420, -224, 238, -455, 273, -14, 322, 406, -35, -7, -637, -196, 245, -181, -574, 462, 147, 924, 217, -329, -140, -7, -371, -777},
 "Name" -> "Expansion of Product_{n>=1} (1 - x^n)^7.",
 "Comments" -> {},
 "References" -> {"Morris Newman, A table of the coefficients of the powers of eta(tau). Nederl. Akad. Wetensch. Proc. Ser. A. 59 = Indag. Math. 18 (1956), 204-216.", "N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"Seiichi Manyama, <a href=\"/A000730/b000730.txt\">Table of n, a(n) for n = 0..10000</a>", "Matthew Boylan, <a href=\"http://dx.doi.org/10.1016/S0022-314X(02)00037-9\">Exceptional congruences for the coefficients of certain eta-product newforms</a>, J. Number Theory 98 (2003), no. 2, 377-389. MR1955423 (2003k:11071)", "Morris Newman, <a href=\"/A000727/a000727.pdf\">A table of the coefficients of the powers of eta(tau)</a>, Nederl. Akad. Wetensch. Proc. Ser. A. 59 = Indag. Math. 18 (1956), 204-216. [Annotated scanned copy]", "Simon Plouffe, <a href=\"https://arxiv.org/abs/2509.15609\">Numbers in the base e^Pi</a>, arXiv:2509.15609 [math.NT], 2025. See p. 12/24, marked 9.", "<a href=\"/index/Pro#1mxtok\">Index entries for expansions of Product_{k >= 1} (1-x^k)^m</a>"},
 "Formulae" -> {"a(0) = 1, a(n) = -(7/n)*Sum_{k=1..n} A000203(k)*a(n-k) for n > 0. - _Seiichi Manyama_, Mar 26 2017", "G.f.: exp(-7*Sum_{k>=1} x^k/(k*(1 - x^k))). - _Ilya Gutkovskiy_, Feb 05 2018", "Empirical: Sum_{n>=0} a(n) / exp(n*Pi) = (1/8) * exp(7*Pi/24) * Pi^(7/4) * 2^(3/8) / Gamma(3/4)^7 = A388090. - _Simon Plouffe_, Sep 14 2025"},
 "Examples" -> {},
 "CrossReferences" -> {},
 "Keywords" -> {"sign"},
 "Offset" -> {0, 2},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {},
 "MathematicaCode" -> {"CoefficientList[QPochhammer[x]^7 + O[x]^50, x] (* _Jean-François Alcover_, Feb 10 2016 *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {},
 "PureFunction" -> Function[n, SeriesCoefficient[QPochhammer[x]^7, {x, 0, n}]],
 "LLMComment" -> "Coefficients of the expansion of Product_{n>=1}(1-x^n)^7, computed via QPochhammer raised to the 7th power and extracting the n-th series coefficient.",
 "SequenceClassification" -> "Combinatorial",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 46
|>]
|>