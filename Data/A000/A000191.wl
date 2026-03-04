<|
 "ID" -> "A000191",
 "Sequence" -> {2, 46, 3362, 515086, 135274562, 54276473326, 30884386347362, 23657073914466766, 23471059057478981762, 29279357851856595135406, 44855282210826271011257762, 82787899853638102222862479246, 181184428895772987376073015175362, 463938847087789978515380344866258286},
 "Name" -> "Generalized tangent numbers d(3, n).",
 "Comments" -> {},
 "References" -> {"N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"Peter Luschny, <a href=\"/A000191/b000191.txt\">Table of n, a(n) for n = 0..250</a>", "Daniel Shanks, <a href=\"http://dx.doi.org/10.1090/S0025-5718-1967-0223295-5\">Generalized Euler and class numbers</a>, Math. Comp. 21 (1967)  689-694.", "Daniel Shanks, <a href=\"http://dx.doi.org/10.1090/S0025-5718-1968-0227093-9\">Corrigenda to: \"Generalized Euler and class numbers\"</a>, Math. Comp. 22 (1968), 699.", "Daniel Shanks, <a href=\"/A000003/a000003.pdf\">Generalized Euler and class numbers</a>, Math. Comp. 21 (1967), 689-694; 22 (1968), 690. [Annotated scanned copy]", "Eric Weisstein's World of Mathematics, <a href=\"https://mathworld.wolfram.com/TangentNumber.html\">Tangent Number</a>."},
 "Formulae" -> {"a(n) = 2*A002439(n). - _N. J. A. Sloane_, Nov 06 2009", "E.g.f.: (2*sin(t))/(2*cos(2*t) - 1), odd terms only. - _Peter Luschny_, Oct 17 2020", "Alternative form for e.g.f.: a(n) = (2*n+1)!*[x^(2*n)](sqrt(3)/(6*x))*(sec(x + Pi/3) + sec(x + 2*Pi/3)). - _Peter Bala_, Nov 16 2020", "a(n) = (-1)^(n+1)*6^(2*n+1)*euler(2*n+1, 1/6). - _Peter Luschny_, Nov 26 2020"},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A000187, A000192, A002437, A002439, A156172, A235606 (row 3).", "Cf. A000436, A007289, overview in A349264."},
 "Keywords" -> {"nonn", "easy"},
 "Offset" -> {0, 1},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"More terms from _Eric W. Weisstein_, Aug 30 2001", "Offset set to 0 by _Peter Luschny_, Nov 26 2020"},
 "MathematicaCode" -> {"(* Formulas from D. Shanks, see link, p. 690. *)", "L[ a_, s_, t_:10000 ] := Plus@@Table[ N[ JacobiSymbol[ -a, 2k+1 ](2k+1)^(-s), 30 ], {k, 0, t} ]; d[ a_, n_, t_:10000 ] := (2n-1)!/Sqrt[ a ](2a/Pi)^(2n)L[ -a, 2n, t ] (* _Eric W. Weisstein_, Aug 30 2001 *)"},
 "MapleCode" -> {"gf := (2*sin(t))/(2*cos(2*t) - 1): ser := series(gf, t, 26):", "seq((2*n+1)!*coeff(ser, t, 2*n+1), n=0..23); # _Peter Luschny_, Oct 17 2020", "a := n -> (-1)^n*(-6)^(2*n+1)*euler(2*n+1, 1/6):", "seq(a(n), n = 0..13); # _Peter Luschny_, Nov 26 2020"},
 "OtherCode" -> <|
 
|>,
 "FormerIDs" -> {"M2166", "N0864", "#73", "Feb", "16", "2025", "08:32:20"},
 "CrossReferenceIDs" -> {"A000187", "A000192", "A000436", "A002437", "A002439", "A007289", "A156172", "A235606", "A349264"},
 "PureFunction" -> Function[n, 2*SeriesCoefficient[Sin[t]/(Cos[2*t] - 1/2), {t, 0, 2*n + 1}]*(2*n + 1)!],
 "LLMComment" -> "Generalized tangent numbers d(3,n), computed as twice A002439(n) via the e.g.f. 2*sin(t)/(2*cos(2t)-1) extracting odd-indexed coefficients scaled by (2n+1)!",
 "SequenceClassification" -> "Analytic"
|>