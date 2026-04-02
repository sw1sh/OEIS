<|
 "ID" -> "A000222",
 "FormerIDs" -> {"M2602", "N1029"},
 "Revision" -> 33,
 "LastModified" -> "Jun 13 2019 19:56:11",
 "Sequence" -> {0, 0, 1, 3, 6, 38, 213, 1479, 11692, 104364, 1036809, 11344859, 135548466, 1755739218, 24504637741, 366596136399, 5852040379224, 99283915922264, 1783921946910417, 33840669046326579, 675849838112277598, 14174636583759324798},
 "Name" -> "Coefficients of ménage hit polynomials.",
 "Comments" -> {},
 "References" -> {"J. Riordan, An Introduction to Combinatorial Analysis, Wiley, 1958, p. 198.", "N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"Alois P. Heinz, <a href=\"/A000222/b000222.txt\">Table of n, a(n) for n = 0..150</a>", "R. C. Read, <a href=\"/A000684/a000684_1.pdf\">Letter to N. J. A. Sloane, Oct. 29, 1976</a>"},
 "Formulae" -> {"a(n) ~ 2/exp(2) * n!. - _Vaclav Kotesovec_, Sep 06 2014", "a(n)+2*a(n+p)+a(n+2*p) is divisible by p for any prime p. - _Mark van Hoeij_, Jun 13 2019"},
 "Examples" -> {},
 "CrossReferences" -> {"A diagonal of A058057."},
 "Keywords" -> {"nonn"},
 "Offset" -> {0, 4},
 "Author" -> "_N. J. A. Sloane_, _Simon Plouffe_",
 "Extensions" -> {},
 "MathematicaCode" -> {"max = 30; f[x_, y_] := Sum[n!*((x*y)^n/(1+x*(y-1))^(2*n+1)), {n, 0, max}]; t = MapIndexed[Take[#1, First[#2]]&, CoefficientList[Series[f[x, y], {x, 0, max}, {y, 0, max}], {x, y}]] ; a[0] = a[1] = 0; a[n_] := t[[n+1, n-1]]; Table[a[n], {n, 0, max}] (* _Jean-François Alcover_, Mar 11 2014, after _Vladeta Jovovic_ *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {"A058057"},
 "PureFunction" -> Function[n, If[n < 2, 0, Sum[(-1)^(k - (n - 2))*Binomial[k, n - 2]*Binomial[2*n - k, k]*(n - k)!, {k, n - 2, n}]]],
 "LLMComment" -> "Coefficients of ménage hit polynomials; translated from the Java menageHitPolynomial(n).coeff(2) code.",
 "SequenceClassification" -> "Combinatorial"
|>