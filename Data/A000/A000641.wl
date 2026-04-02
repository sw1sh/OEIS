<|
 "ID" -> "A000641",
 "FormerIDs" -> {"M1456", "N0575"},
 "Revision" -> 19,
 "LastModified" -> "Feb 01 2022 01:06:53",
 "Sequence" -> {0, 1, 2, 5, 14, 39, 109, 312, 890, 2552, 7325, 21047, 60465, 173750, 499068, 1433071, 4113105, 11799780, 33834367, 96968462, 277771344, 795310628, 2276055442, 6510786627, 18616389094, 53207964655, 152014267327, 434136228215},
 "Name" -> "Number of paraffins C_n H_{2n-1} X_3 with n carbon atoms.",
 "Comments" -> {},
 "References" -> {"N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"G. Polya, <a href=\"http://dx.doi.org/10.1524/zkri.1936.93.1.415\">Algebraische Berechnung der Anzahl der Isomeren einiger organischer Verbindungen</a>, Zeit. f. Kristall., 93 (1936), 415-443; line 7 of Table I.", "G. Polya, <a href=\"/A000598/a000598_3.pdf\">Algebraische Berechnung der Anzahl der Isomeren einiger organischer Verbindungen</a>,  Zeit. f. Kristall., 93 (1936), 415-443; Table I, line 7. (Annotated scanned copy)", "G. Polya, <a href=\"/A000598/a000598_3.pdf\">Algebraische Berechnung der Anzahl der Isomeren einiger organischer Verbindungen</a>,  Zeit. f. Kristall., 93 (1936), 415-443; Table I, line 7. (Annotated scanned copy)"},
 "Formulae" -> {"G.f.: A(x) = ((x*r)/6)*( 1/(1-x*R)^3 + 3/((1-x*R)*(1-x^2*R2)) + 2/(1-x^3*R3)); r = A000598(x), R=A000642(x)/x, Ri=R(x^i)."},
 "Examples" -> {},
 "CrossReferences" -> {},
 "Keywords" -> {"nonn", "easy"},
 "Offset" -> {0, 3},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {},
 "MathematicaCode" -> {},
 "MapleCode" -> {},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {},
 "LLMComment" -> "Number of paraffins C_n H_{2n-1} X_3 with n carbon atoms; implemented from the generating-function structure used by the Java code via A000598 and A000642.",
 "SequenceClassification" -> "Combinatorial",
 "PureFunction" -> Function[n, If[n == 0, 0, Coefficient[Series[(x*(r[x]/6))*(1/(1 - x*R[x])^3 + 3/((1 - x*R[x])*(1 - x^2*R[x^2])) + 2/(1 - x^3*R[x^3])), {x, 0, n}], x, n]]]
|>