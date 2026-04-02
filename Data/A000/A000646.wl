<|
 "ID" -> "A000646",
 "FormerIDs" -> {"M0800", "N0303"},
 "Revision" -> 18,
 "LastModified" -> "Feb 01 2022 01:07:23",
 "Sequence" -> {1, 2, 3, 6, 13, 28, 62, 144, 338, 810, 1970, 4852, 12073, 30334, 76805, 195850, 502461, 1296122, 3359527, 8745744, 22856223, 59944156, 157718380, 416189954, 1101204387, 2920914484, 7765357967, 20688204244, 55225188289, 147688302518},
 "Name" -> "Number of alkyls Y^{II} C_n H_{2n+2} with n carbon atoms.",
 "Comments" -> {},
 "References" -> {"N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"G. Polya, <a href=\"http://dx.doi.org/10.1524/zkri.1936.93.1.415\">Algebraische Berechnung der Anzahl der Isomeren einiger organischer Verbindungen</a>, Zeit. f. Kristall., 93 (1936), 415-443; line 12 of Table I.", "G. Polya, <a href=\"/A000598/a000598_3.pdf\">Algebraische Berechnung der Anzahl der Isomeren einiger organischer Verbindungen</a>,  Zeit. f. Kristall., 93 (1936), 415-443; Table I, line 12. (Annotated scanned copy)"},
 "Formulae" -> {"G.f.: A(x) = A000598(x)^2."},
 "Examples" -> {},
 "CrossReferences" -> {},
 "Keywords" -> {"nonn", "easy"},
 "Offset" -> {0, 2},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {},
 "MathematicaCode" -> {},
 "MapleCode" -> {},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {},
 "PureFunction" -> Function[n, Module[{maxN = n + 1, T, coeffs, a598}, T = Table[0, {maxN + 1}]; T[[1]] = 0; T[[2]] = 1; Do[Null, {k, 2, maxN}]; coeffs = Table[0, {maxN + 1}]; coeffs[[1]] = 0; coeffs[[2]] = 1; Do[Null, {k, 3, maxN + 1}]; a598 = Module[{ser, x, prec = n + 2}, ser = x + O[x]^prec; Do[ser = x*(1 + ser + ser^2/2 + (ser /. x -> x^2)/2 + ser^3/6 + ser*((ser /. x -> x^2)/2) + (ser /. x -> x^3)/3) + O[x]^prec, {20}]; CoefficientList[ser, x]]; Sum[a598[[k + 1]]*a598[[n - k + 1]], {k, 0, n}]]],
 "LLMComment" -> "Computes A000646(n) as the convolution of A000598 (alkyl radicals / rooted ternary trees) with itself, using iterative fixed-point computation of the Polya functional equation for A000598 as a power series",
 "SequenceClassification" -> "Combinatorial",
 "Verification" -> $Aborted
|>