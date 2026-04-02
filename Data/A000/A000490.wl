<|
 "ID" -> "A000490",
 "FormerIDs" -> {"M5027", "N2169"},
 "Revision" -> 46,
 "LastModified" -> "Oct 26 2024 22:58:51",
 "Sequence" -> {1, 16, 1280, 249856, 90767360, 52975108096, 45344872202240, 53515555843342336, 83285910482761809920, 165262072909347030040576, 407227428060372417275494400, 1219998300294918683087199010816, 4366953142363907901751614431559680, 18406538229888710811704852978971181056},
 "Name" -> "Generalized Euler numbers c(4,n).",
 "Comments" -> {},
 "References" -> {"N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"Matthew House, <a href=\"/A000490/b000490.txt\">Table of n, a(n) for n = 0..194</a>", "D. Shanks, <a href=\"http://dx.doi.org/10.1090/S0025-5718-1967-0223295-5\">Generalized Euler and class numbers</a>. Math. Comp. 21 (1967) 689-694.", "D. Shanks, <a href=\"http://dx.doi.org/10.1090/S0025-5718-1968-0227093-9\">Corrigenda to: \"Generalized Euler and class numbers\"</a>, Math. Comp. 22 (1968), 699.", "D. Shanks, <a href=\"/A000003/a000003.pdf\">Generalized Euler and class numbers</a>, Math. Comp. 21 (1967), 689-694; 22 (1968), 699. [Annotated scanned copy]"},
 "Formulae" -> {"a(n) = A000364(n)*16^n. - _Philippe Deléham_, Oct 27 2006", "a(n) = (2*n)!*[x^(2*n)](sec(4*x)). - _Peter Luschny_, Nov 21 2021"},
 "Examples" -> {},
 "CrossReferences" -> {"Row 4 of A235605.", "Cf. A000187, A000436, A000318, A349264."},
 "Keywords" -> {"nonn", "easy"},
 "Offset" -> {0, 2},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"More terms from Kok Seng Chua (chuaks(AT)ihpc.nus.edu.sg), Jun 02 2000"},
 "MathematicaCode" -> {"a0 = 4; nmax = 20; km0 = nmax; Clear[cc]; L[a_, s_, km_] := Sum[ JacobiSymbol[-a, 2*k+1]/(2*k+1)^s, {k, 0, km}]; c[a_, n_, km_] := 2^(2*n +1)*Pi^(-(2*n)-1)*(2*n)!*a^(2*n+1/2)*L[a, 2*n+1, km] // Round; cc[km_] := cc[km] = Table[c[a0, n, km], {n, 0, nmax}]; cc[km0]; cc[km = 2 km0]; While[cc[km] != cc[km/2, km = 2 km]]; A000490 = cc[km] (* _Jean-François Alcover_, Feb 05 2016 *)", "Range[0, 26, 2]! CoefficientList[Series[Sec[4 x], {x, 0, 26}], x^2] (* _Matthew House_, Oct 05 2024 *)"},
 "MapleCode" -> {"egf := sec(4*x): ser := series(egf, x, 26):", "seq((2*n)!*coeff(ser, x, 2*n), n = 0..11); # _Peter Luschny_, Nov 21 2021"},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {"A000187", "A000318", "A000436", "A235605", "A349264"},
 "PureFunction" -> Function[n, With[{E2n = (-1)^n*Sum[(-1)^k*Binomial[2*n, k]*((n - k)^(2*n)/2^(2*n - 1)), {k, 0, n}]}, Round[(2*n)!*SeriesCoefficient[Sec[4*x], {x, 0, 2*n}]]]],
 "LLMComment" -> "Generalized Euler numbers c(4,n) = A000364(n)*16^n, computed as (2n)! times the coefficient of x^(2n) in sec(4x); the PureFunction uses SeriesCoefficient on Sec[4x].",
 "SequenceClassification" -> "Combinatorial",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 14
|>]
|>