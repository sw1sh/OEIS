<|
 "ID" -> "A000033",
 "FormerIDs" -> {"M0602", "N0216"},
 "Revision" -> 56,
 "LastModified" -> "Jul 14 2025 06:17:52",
 "Sequence" -> {0, 2, 3, 4, 40, 210, 1477, 11672, 104256, 1036050, 11338855, 135494844, 1755206648, 24498813794, 366526605705, 5851140525680, 99271367764480, 1783734385752162, 33837677493828171, 675799125332580020, 14173726082929399560, 311462297063636041906},
 "Name" -> "Coefficients of ménage hit polynomials.",
 "Comments" -> {},
 "References" -> {"J. Riordan, An Introduction to Combinatorial Analysis, Wiley, 1958, p. 197.", "N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"David W. Wilson, <a href=\"/A000033/b000033.txt\">Table of n, a(n) for n = 1..100</a>"},
 "Formulae" -> {"a(n) = coefficient of t^2 in polynomial p(t) = Sum_{k=0..n} 2*n*C(2*n-k,k)*(n-k)!*(t-1)^k/(2*n-k).", "a(n) = Sum_{k=2..n} (-1)^k*n*(2*n-k-1)!*(n-k)!/((2*n-2*k)!*(k-2)!). - _David W. Wilson_, Jun 22 2006", "a(n) = n*A000426(n) - _Vladeta Jovovic_, Dec 27 2007", "Recurrence: (n-3)*(n-2)*(2*n-5)*(2*n-7)*a(n) = (n-3)*(n-2)*n*(2*n-7)^2*a(n-1) + (n-4)*(n-3)*n*(2*n-3)^2*a(n-2) + (n-2)*n*(2*n-5)*(2*n-3)*a(n-3). - _Vaclav Kotesovec_, Oct 26 2012", "a(n) ~ 2/e^2*n!. - _Vaclav Kotesovec_, Oct 26 2012", "From _Mark van Hoeij_, Jun 09 2019: (Start)", "a(n) = round(2*(exp(-2)*n*(4*BesselK(n,2) - (2*n-5)*BesselK(n-1,2)) - (-1)^n)), for n > 9.", "a(n) = (3/2)*(A000159(n+1)*n/(n+1) - A000159(n))/(n-1) for n > 2. (End)", "Conjecture: a(n) + 2*a(n+p) + a(n+2*p) is divisible by p for any prime p. - _Mark van Hoeij_, Jun 10 2019"},
 "Examples" -> {},
 "CrossReferences" -> {"A diagonal of A058087.", "Cf. A000159, A000179, A000425."},
 "Keywords" -> {"nonn", "easy"},
 "Offset" -> {1, 2},
 "Author" -> "_N. J. A. Sloane_ and _Simon Plouffe_",
 "Extensions" -> {"Extended to 34 terms by _N. J. A. Sloane_, May 25 2005", "Edited and further extended by _David W. Wilson_, Dec 27 2007"},
 "MathematicaCode" -> {"Table[n*Sum[(-1)^k*(2*n-k-1)!*(n-k)!/((2*n-2*k)!*(k-2)!),{k,2,n}],{n,1,20}] (* _Vaclav Kotesovec_, Oct 26 2012 *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 "Haskell" -> {"fac = a000142\na n = sum $ map f [2..n]\nwhere f k = g k `div` h k\ng k = (-1)^k * n * fac (2*n-k-1) * fac (n-k)\nh k = fac (2*n-2*k) * fac (k-2)\n-- _James Spahlinger_, Oct 08 2012"},
 "Magma" -> {"[0] cat [&+[(-1)^k*n*Factorial(2*n-k-1)*Factorial(n-k)/(Factorial(2*n-2*k)*Factorial(k-2)): k in [2..n]]: n in [2..25]]; // _Vincenzo Librandi_, Jun 11 2019"},
 "SageMath" -> {"def A000033(n): return n*sum((-1)^k*(2*n-3-2*k)*factorial(n-k-2)*binomial(2*n-k-3, k) for k in range(n-1)) # _G. C. Greubel_, Jul 10 2025"}
|>,
 "CrossReferenceIDs" -> {"A000159", "A000179", "A000425", "A058087"},
 "FormattedWLCode" -> <|
 "Table" -> {HoldForm[Table[n*Sum[(-1)^k*(2*n - k - 1)!*((n - k)!/((2*n - 2*k)!*(k - 2)!)), {k, 2, n}], {n, 1, 20}]]}
|>,
 "PureFunction" -> Function[n, n*Sum[(-1)^k*(2*n - k - 1)!*((n - k)!/((2*n - 2*k)!*(k - 2)!)), {k, 2, n}]],
 "LLMComment" -> "Coefficients of menage hit polynomials. Related to probleme des menages (married couples seating).",
 "SequenceClassification" -> "Combinatorial",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 22
|>]
|>