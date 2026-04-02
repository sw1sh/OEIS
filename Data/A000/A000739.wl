<|
 "ID" -> "A000739",
 "FormerIDs" -> {"M5006", "N2155"},
 "Revision" -> 33,
 "LastModified" -> "Oct 02 2025 11:51:13",
 "Sequence" -> {1, -16, 104, -320, 260, 1248, -3712, 1664, 6890, -7280, -5568, -4160, 33176, 4640, -74240, 29824, 14035, 54288, 27040, -142720, 1508, -110240, 289536, 222720, -380770, -83200, -123904, 142912, 7640, 408000, 386048},
 "Name" -> "Expansion of Product_{k>=1} (1 - x^k)^16.",
 "Comments" -> {},
 "References" -> {"Morris Newman, A table of the coefficients of the powers of eta(tau), Nederl. Akad. Wetensch. Proc. Ser. A. 59 = Indag. Math. 18 (1956), 204-216.", "N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"Seiichi Manyama, <a href=\"/A000739/b000739.txt\">Table of n, a(n) for n = 0..10000</a>", "Matthew Boylan, <a href=\"http://dx.doi.org/10.1016/S0022-314X(02)00037-9\">Exceptional congruences for the coefficients of certain eta-product newforms</a>, J. Number Theory 98 (2003), no. 2, 377-389.", "Simon Plouffe, <a href=\"https://arxiv.org/abs/2509.15609\">Numbers in the base e^Pi</a>, arXiv:2509.15609 [math.NT], 2025. See p. 13/24, marked 10.", "<a href=\"/index/Pro#1mxtok\">Index entries for expansions of Product_{k >= 1} (1-x^k)^m</a>"},
 "Formulae" -> {"a(0) = 1, a(n) = -(16/n)*Sum_{k=1..n} A000203(k)*a(n-k) for n > 0. - _Seiichi Manyama_, Mar 27 2017", "G.f.: exp(-16*Sum_{k>=1} x^k/(k*(1 - x^k))). - _Ilya Gutkovskiy_, Feb 05 2018", "Empirical: Sum_{n>=0} a(n) / exp(n*Pi) = (1/64) * exp(2*Pi/3) * Pi^4 / Gamma(3/4)^16 = A388093. - _Simon Plouffe_, Sep 14 2025"},
 "Examples" -> {},
 "CrossReferences" -> {},
 "Keywords" -> {"sign", "easy"},
 "Offset" -> {0, 2},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {},
 "MathematicaCode" -> {},
 "MapleCode" -> {},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {},
 "PureFunction" -> Function[n, SeriesCoefficient[Product[(1 - x^k)^16, {k, 1, n}], {x, 0, n}]],
 "LLMComment" -> "Coefficients of the expansion of Product_{k>=1}(1-x^k)^16; computed via series expansion of the truncated product up to order n.",
 "SequenceClassification" -> "Combinatorial",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 31
|>]
|>