<|
 "ID" -> "A000425",
 "FormerIDs" -> {"M4507", "N1908"},
 "Revision" -> 34,
 "LastModified" -> "May 09 2020 15:12:15",
 "Sequence" -> {2, 0, 0, 8, 30, 192, 1344, 10800, 97434, 976000, 10749024, 129103992, 1679495350, 23525384064, 353028802560, 5650370001120, 96082828074162, 1729886440780800, 32874134679574208, 657589108734075240, 13811277748363437006, 303884178002526338624},
 "Name" -> "Coefficients of ménage hit polynomials.",
 "Comments" -> {},
 "References" -> {"J. Riordan, An Introduction to Combinatorial Analysis, Wiley, 1958, p. 197.", "N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {},
 "Formulae" -> {"It appears that a(n) = round(4*n*exp(-2)*(BesselK(n-1,2)+BesselK(n,2))) when n >= 10. - _Mark van Hoeij_, Oct 25 2011", "Conjecture: (n-1)*(n-3)*a(n) -n*(n-2)*(n-3)*a(n-1) -n*(n-1)*(n-3)*a(n-2) -n *(n-1)*a(n-3)=0. - _R. J. Mathar_, Nov 02 2015", "Conjecture: a(n) = 2*n*A000271(n). - _R. J. Mathar_, Nov 02 2015"},
 "Examples" -> {},
 "CrossReferences" -> {"A diagonal of A058087. Cf. A000179."},
 "Keywords" -> {"nonn"},
 "Offset" -> {1, 1},
 "Author" -> "_N. J. A. Sloane_, _Simon Plouffe_",
 "Extensions" -> {},
 "MathematicaCode" -> {"p[n_] := Sum[2*n/(2*n-k)*Binomial[2*n-k, k]*(n-k)!*(x-1)^k, {k, 0, n}] // CoefficientList[#, x]&; Array[p, 25][[All, 2]] (* _Jean-François Alcover_, Feb 08 2016 *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {"A000179", "A058087"},
 "PureFunction" -> Function[n, CoefficientList[Sum[2*(n/(2*n - k))*Binomial[2*n - k, k]*(n - k)!*(x - 1)^k, {k, 0, n}], x][[2]]],
 "LLMComment" -> "Coefficients of menage hit polynomials; computes the second coefficient of the menage polynomial for n using the explicit sum formula from Mathematica code.",
 "SequenceClassification" -> "Combinatorial",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 22
|>]
|>