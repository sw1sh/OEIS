<|
 "ID" -> "A000331",
 "FormerIDs" -> {"M3848", "N1575"},
 "Revision" -> 36,
 "LastModified" -> "Nov 01 2024 21:27:07",
 "Sequence" -> {5, 14, 1026, 4324, 311387, 6425694, 579783114, 4028104212, 7315072725560, 61358264615344, 9569450876916944, 1632353370882506848, 1365475358484643531856, 15211641461623992544160, 74766806258361827981250240, 936580261005146914634459520, 6083678228249789825160175706880, 1936651082361926268672618636234240, 688115696843061332335070140230720000, 10517068622936239459488783307672335360, 2913914903970372007778735454555848514846720},
 "Name" -> "Related to zeros of Bessel function.",
 "Comments" -> {"a(n) is coefficient of nu in Rayleigh polynomial of index 2n."},
 "References" -> {"N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"Matthew House, <a href=\"/A000331/b000331.txt\">Table of n, a(n) for n = 4..195</a>", "D. H. Lehmer, <a href=\"http://dx.doi.org/10.1090/S0025-5718-45-99084-3\">Zeros of the Bessel function J_{nu}(x)</a>, Math. Comp. 1 (1945), 405-407.", "D. H. Lehmer, <a href=\"/A000175/a000175.pdf\">Zeros of the Bessel function J_{nu}(x)</a>, Math. Comp., 1 (1943-1945), 405-407. [Annotated scanned copy]", "<a href=\"/index/Be#Bessel\">Index entries for sequences related to Bessel functions or polynomials</a>"},
 "Formulae" -> {},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A158616."},
 "Keywords" -> {"nonn"},
 "Offset" -> {4, 1},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"More terms from _Sean A. Irvine_, Nov 11 2010"},
 "MathematicaCode" -> {"sig2n[n_, nu_] := sig2n[n, nu] = If[n == 1, 1/4/(nu + 1), Sum[sig2n[k, nu]*sig2n[n - k, nu], {k, 1, n - 1}]/(nu + n)] // Simplify;", "Phi2n[n_, nu_] := 4^n*Product[(nu + k)^Floor[n/k], {k, 1, n}]*sig2n[n, nu];", "a[n_] := Coefficient[Phi2n[n, x], x, 1];", "Table[a[n], {n, 4, 24}] (* _Jean-François Alcover_, Dec 01 2023, after _R. J. Mathar_ in A158616 *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {"A158616"},
 "PureFunction" -> Function[n, Coefficient[4^n*Product[(x + k)^Floor[n/k], {k, 1, n}]*If[True, Module[{sig2n}, sig2n[m_, nu_] := sig2n[m, nu] = If[m == 1, 1/4/(nu + 1), Sum[sig2n[k, nu]*sig2n[m - k, nu], {k, 1, m - 1}]/(nu + m)]; sig2n[n, x]], 0], x, 1]],
 "LLMComment" -> "Coefficients related to zeros of Bessel functions, computed via recursive sigma functions and Phi polynomials evaluated at specific polynomial coefficients; no simple closed form exists so the recursive Mathematica definition is used.",
 "SequenceClassification" -> "Recursive",
 "Verification" -> $Aborted
|>