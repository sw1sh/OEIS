<|
 "ID" -> "A000649",
 "FormerIDs" -> {"M3958", "N1633"},
 "Revision" -> 20,
 "LastModified" -> "Feb 01 2022 01:07:58",
 "Sequence" -> {1, 5, 30, 115, 425, 1396, 4440, 13470, 40000, 116140, 332827, 942435, 2647450, 7386925, 20511620, 56731383, 156451985, 430462915, 1182341890, 3243215495, 8887664047, 24338341165, 66616422775, 182276901760, 498657609720, 1364083988834},
 "Name" -> "Number of alkyls C_{n+15} H_{2n+10} (Phenan) with n carbon atoms.",
 "Comments" -> {},
 "References" -> {"N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"G. Polya, <a href=\"http://dx.doi.org/10.1524/zkri.1936.93.1.415\">Algebraische Berechnung der Anzahl der Isomeren einiger organischer Verbindungen</a>, Zeit. f. Kristall., 93 (1936), 415-443; line 16 of Table I.", "G. Polya, <a href=\"/A000598/a000598_3.pdf\">Algebraische Berechnung der Anzahl der Isomeren einiger organischer Verbindungen</a>,  Zeit. f. Kristall., 93 (1936), 415-443; Table I, line 16. (Annotated scanned copy)"},
 "Formulae" -> {"G.f.: A(x) = (r(x)^10+r(x^2)^5)/2, r(x) = A000598(x)."},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A000648."},
 "Keywords" -> {"nonn", "easy"},
 "Offset" -> {0, 2},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {},
 "MathematicaCode" -> {},
 "MapleCode" -> {},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {"A000648"},
 "PureFunction" -> Function[n, Module[{nTerms = n + 20, r, rNew, coeffs, A598, rSq, Ax}, r = Table[0, {nTerms}]; r[[1]] = 1; Do[rNew = Table[0, {nTerms}]; rNew[[1]] = 1; Module[{r3 = Take[ListConvolve[r, ListConvolve[r, r, {1, nTerms}], {1, nTerms}], nTerms], rr2 = Table[If[OddQ[k], 0, r[[k/2]]], {k, 1, nTerms}], rr3 = Table[If[Mod[k - 1, 3] != 0, 0, r[[(k - 1)/3 + 1]]], {k, 1, nTerms}]}, Module[{r2mid = Take[ListConvolve[r, rr2, {1, nTerms}], nTerms]}, Do[rNew[[k]] = If[k == 1, 1, (r3[[k - 1]] + 3*r2mid[[k - 1]] + 2*rr3[[k - 1]])/6], {k, 1, nTerms}]]]; r = rNew, {20}]; Module[{r10 = r, rSq = Table[If[OddQ[k], 0, r[[(k + 1)/1]]], {k, 1, nTerms}]}, Module[{rSquared = Table[If[OddQ[k], r[[(k + 1)/2]], 0], {k, 1, nTerms}], p10 = r}, Do[p10 = Take[ListConvolve[p10, r, {1, nTerms}], nTerms], {9}]; Module[{p5sq = rSquared}, Do[p5sq = Take[ListConvolve[p5sq, rSquared, {1, nTerms}], nTerms], {4}]; (p10[[n + 1]] + p5sq[[n + 1]])/2]]]]],
 "LLMComment" -> "Counts alkyls C_{n+15}H_{2n+10} (Phenan) using the generating function (r(x)^10 + r(x^2)^5)/2 where r(x) is the g.f. of A000598 (rooted ternary trees), computed via iterative coefficient extraction",
 "SequenceClassification" -> "Combinatorial",
 "Verification" -> $Aborted
|>