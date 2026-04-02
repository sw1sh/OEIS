<|
 "ID" -> "A000274",
 "FormerIDs" -> {"M3048", "N1236"},
 "Revision" -> 62,
 "LastModified" -> "Oct 02 2025 16:49:48",
 "Sequence" -> {0, 0, 1, 3, 18, 110, 795, 6489, 59332, 600732, 6674805, 80765135, 1057289046, 14890154058, 224497707343, 3607998868005, 61576514013960, 1112225784377144, 21197714949305577, 425131949816628507, 8950146311929021210, 197350726178034917670, 4548464355722328578691},
 "Name" -> "Number of permutations of length n with 2 consecutive ascending pairs.",
 "Comments" -> {"a(n) = number of excedances in all derangements of [n-1]. Example: a(5) = 18 because the derangements of {1,2,3,4} are 4*123, 3*14*2, 3*4*12, 4*3*12, 2*14*3, 2*4*13, 2*3*4*1, 3*4*21, 4*3*21 with the 18 excedances marked. An excedance of a permutation p is a position i such that p(i) > i. See Mantaci and Rakotondrajao article. - _Emeric Deutsch_, May 25 2009", "Appears to be the inverse binomial transform of A001286 (filling the two leading zeros in there), then shifting one place to the right. - _R. J. Mathar_, Apr 04 2012", "Mathar's conjecture is true and the conjectured formula a(n) = (1/2)*([n!/e] - [(n-1)!/e]) is true (see Fried link). - _Sela Fried_, Sep 27 2025"},
 "References" -> {"F. N. David, M. G. Kendall and D. E. Barton, Symmetric Function and Allied Tables, Cambridge, 1966, p. 263.", "John Riordan, An Introduction to Combinatorial Analysis, Wiley, 1958, p. 210 (divided by 2).", "N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"Alois P. Heinz, <a href=\"/A000274/b000274.txt\">Table of n, a(n) for n = 1..150</a>", "Sela Fried, <a href=\"/A000274/a000274.pdf\">On sequence A000274 in the OEIS</a>, 2025.", "Roberto Mantaci and Fanja Rakotondrajao, <a href=\"https://doi.org/10.1016/S0196-8858(02)00531-6\">Exceedingly deranging!</a>, Advances in Appl. Math., 30 (2003), 177-188."},
 "Formulae" -> {"a(n) = (1 + n) a(n - 1) + (3 + n) a(n - 2) + (3 - n) a(n - 3) + (2 - n) a(n - 4).", "E.g.f.: (x^2/2)*exp(-x)/(1-x)^2. - _Vladeta Jovovic_, Jan 03 2003", "a(n) = (n-1)^2/(n-2)*a(n-1)-(-1)^n*(n-1)/2, n>2, a(2)=0. - _Vladeta Jovovic_, Aug 31 2003", "a(n) = (1/2)*([n!/e] - [(n-1)!/e]) (conjectured).", "a(n) = Sum_{k>=1} (k*A046739(n,k)). - _Emeric Deutsch_, May 25 2009", "a(n) = (n-1)*Gamma(n,-1)*exp(-1)/2 where Gamma = incomplete Gamma function. - _Mark van Hoeij_, Nov 11 2009", "a(n) = A145887(n-1) + A145886(n-1). - _Anton Zakharov_, Aug 28 2016", "a(n) ~ sqrt(Pi/2) * n^(n+1/2) / exp(n+1). - _Amiram Eldar_, Sep 20 2025 [corrected by _Sela Fried_, Sep 27 2025]"},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A010027, A000255, A000166, A000313, A001260, A001261.", "A diagonal in triangle A010027.", "Cf. A046739. - _Emeric Deutsch_, May 25 2009", "Cf. A145887, A145886."},
 "Keywords" -> {"easy", "nonn"},
 "Offset" -> {1, 4},
 "Author" -> "_N. J. A. Sloane_ and _Simon Plouffe_",
 "Extensions" -> {"Name clarified and offset changed by _N. J. A. Sloane_, Apr 12 2014"},
 "MathematicaCode" -> {"Table[Subfactorial[n]*n/2, {n, 2, 20}] (* _Zerinvary Lajos_, Jul 09 2009 *)"},
 "MapleCode" -> {"a:= n->sum((n-1)!*sum((-1)^k/k!/2, j=1..n-1), k=0..n-1): seq(a(n), n=1..23); # _Zerinvary Lajos_, May 17 2007"},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {"A000166", "A000255", "A000313", "A001260", "A001261", "A010027", "A046739", "A145886", "A145887"},
 "PureFunction" -> Function[n, (n - 1)!*SeriesCoefficient[(x^2/2)*(Exp[-x]/(1 - x)^2), {x, 0, n - 1}]],
 "LLMComment" -> "Permutations with 2 consecutive ascending pairs. E.g.f.: x^2/2*e^(-x)/(1-x)^2. Ref: Jovovic 2003.",
 "SequenceClassification" -> "Combinatorial",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 23
|>]
|>