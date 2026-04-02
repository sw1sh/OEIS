<|
 "ID" -> "A000305",
 "FormerIDs" -> {"M3543", "N1435"},
 "Revision" -> 32,
 "LastModified" -> "Dec 20 2025 04:22:21",
 "Sequence" -> {1, 4, 18, 89, 466, 2537, 14209, 81316, 473338, 2793454, 16674417, 100487896, 610549829, 3735850007, 23000055178, 142370597601, 885521350882, 5531501612071, 34686798239678, 218273864005214, 1377897874711437},
 "Name" -> "Number of certain rooted planar maps.",
 "Comments" -> {},
 "References" -> {"N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"Vincenzo Librandi, <a href=\"/A000305/b000305.txt\">Table of n, a(n) for n = 1..200</a>", "W. G. Brown, <a href=\"http://dx.doi.org/10.4153/CJM-1963-056-7\">Enumeration of non-separable planar maps</a>, Canad. J. Math., 15 (1963), 526-545.", "W. G. Brown, <a href=\"/A000087/a000087.pdf\">Enumeration of non-separable planar maps</a> [Annotated scanned copy]"},
 "Formulae" -> {"a(n) ~ 3^(3*n + 3/2) / (5 * sqrt(Pi) * n^(3/2) * 2^(2*n)). - _Vaclav Kotesovec_, Dec 20 2025"},
 "Examples" -> {},
 "CrossReferences" -> {"Row sums of A046652."},
 "Keywords" -> {"nonn"},
 "Offset" -> {1, 2},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"More terms from _Emeric Deutsch_, Mar 03 2004"},
 "MathematicaCode" -> {"t[n_, k_] := If[k <= n, k*Sum[(2*j-k+1)*(j-1)!*(3*n-k-j)!/(j-k+1)!/(j-k)!/ (2*k-j-1)!/(n-j)!, {j, k, Min[n, 2*k-1]}]/(2*n-k+1)!, 0]; a[n_] := Sum[ t[n, k], {k, 1, n}]; Array[a, 21] (* _Jean-François Alcover_, Feb 07 2016 after Herman Jamke in A046652 *)"},
 "MapleCode" -> {"with(linalg): T := proc(n,k) if k<=n then k*sum((2*j-k+1)*(j-1)!*(3*n-k-j)!/(j-k+1)!/(j-k)!/(2*k-j-1)!/(n-j)!,j=k..min(n,2*k-1))/(2*n-k+1)! else 0 fi end:A := matrix(30,30,T): seq(sum(A[i,j],j=1..i),i=1..30);", "R := RootOf(x-t*(t-1)^2, t); ogf := series((R+1)/((1-R-R^2)*(R-1)^2), x=0, 20); # _Mark van Hoeij_, Nov 08 2011"},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {"A046652"},
 "PureFunction" -> Function[n, Module[{t}, t[nn_, k_] := If[k <= nn, k*(Sum[(2*j - k + 1)*(j - 1)!*((3*nn - k - j)!/(j - k + 1)!/(j - k)!/(2*k - j - 1)!/(nn - j)!), {j, k, Min[nn, 2*k - 1]}]/(2*nn - k + 1)!), 0]; Sum[t[n, k], {k, 1, n}]]],
 "LLMComment" -> "Counts certain rooted planar maps using a double sum formula involving factorials, summing over internal parameters k and j.",
 "SequenceClassification" -> "Combinatorial",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 21
|>]
|>