<|
 "ID" -> "A000518",
 "FormerIDs" -> {"M5432", "N2361"},
 "Revision" -> 33,
 "LastModified" -> "May 07 2018 22:22:46",
 "Sequence" -> {272, 24611, 515086, 4456448, 23750912, 93241002, 296327464, 806453248, 1951153920, 4300685074, 8787223186, 16878338048, 30768878848, 53624926972, 89982082488, 146028888064, 230022888960, 353194774434, 529896144586},
 "Name" -> "Generalized tangent numbers d_(n,4).",
 "Comments" -> {},
 "References" -> {"N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"Lars Blomberg, <a href=\"/A000518/b000518.txt\">Table of n, a(n) for n = 1..1000</a>", "D. Shanks, <a href=\"http://dx.doi.org/10.1090/S0025-5718-1967-0223295-5\">Generalized Euler and class numbers</a>. Math. Comp. 21 (1967) 689-694.", "D. Shanks, <a href=\"http://dx.doi.org/10.1090/S0025-5718-1968-0227093-9\">Corrigenda to: \"Generalized Euler and class numbers\"</a>, Math. Comp. 22 (1968), 699"},
 "Formulae" -> {},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A000061 for d_(n,1), A000176 for d_(n,2), A000488 for d_(n,3)."},
 "Keywords" -> {"nonn"},
 "Offset" -> {1, 1},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"More terms from Kok Seng Chua (chuaks(AT)ihpc.nus.edu.sg), Jun 03 2000"},
 "MathematicaCode" -> {"amax = 20; km0 = 10; Clear[dd]; L[a_, s_, km_] := Sum[ JacobiSymbol[ -a, 2 k + 1]/(2 k + 1)^s, {k, 0, km}]; d[1, n_, km_] := 2 (2 n - 1)! L[-1, 2 n, km] (2/Pi)^(2 n) // Round; d[a_ /; a > 1, n_, km_] := (2 n - 1)! L[-a, 2 n, km] (2 a/Pi)^(2 n)/Sqrt[a] // Round; dd[km_] := dd[km] = Table[d[a, 4, km], {a, 1, amax}]; dd[km0]; dd[km = 2 km0]; While[dd[km] != dd[km/2, km = 2 km]]; A000518 = dd[km] (* _Jean-François Alcover_, Feb 09 2016 *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {"A000061", "A000176", "A000488"},
 "PureFunction" -> Function[n, Module[{L, d, km = 10, prev, curr}, L[a_, s_, kk_] := Sum[JacobiSymbol[-a, 2*k + 1]/(2*k + 1)^s, {k, 0, kk}]; d[a_, nn_, kk_] := Round[(2*nn - 1)!*L[a, 2*nn, kk]*((2*(a/Pi))^(2*nn)/Sqrt[a])]; prev = Table[d[a, 4, km], {a, 1, n}]; km *= 2; curr = Table[If[a == 1, Round[2*(2*4 - 1)!*L[-1, 2*4, km]*(2/Pi)^(2*4)], d[a, 4, km]], {a, 1, n}]; While[curr =!= prev, prev = curr; km *= 2; curr = Table[If[a == 1, Round[2*(2*4 - 1)!*L[-1, 2*4, km]*(2/Pi)^(2*4)], d[a, 4, km]], {a, 1, n}]]; curr[[n]]]],
 "LLMComment" -> "Generalized tangent numbers d_(n,4); translated from the provided Mathematica code computing dd[km] via stabilized truncated Jacobi-symbol L-series.",
 "SequenceClassification" -> "Analytic"
|>