<|
 "ID" -> "A000310",
 "FormerIDs" -> {"M3612", "N1464"},
 "Revision" -> 37,
 "LastModified" -> "Feb 12 2022 03:38:06",
 "Sequence" -> {1, 4, 26, 234, 2696, 37919, 630521, 12111114, 264051201, 6445170229, 174183891471, 5164718385337, 166737090160871, 5822980248613990, 218756388226681557, 8797723991458469015, 377159237609540937788, 17170729962232112834302, 827382365085791968518198, 42070004707327023844695198},
 "Name" -> "Coefficients of iterated exponentials.",
 "Comments" -> {},
 "References" -> {"J. Ginsburg, Iterated exponentials, Scripta Math., 11 (1945), 340-353.", "N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"T. D. Noe, <a href=\"/A000310/b000310.txt\">Table of n, a(n) for n=1..100</a>", "P. J. Cameron, <a href=\"http://www.cs.uwaterloo.ca/journals/JIS/VOL3/groups.html\">Sequences realized by oligomorphic permutation groups</a>, J. Integ. Seqs. Vol. 3 (2000), #00.1.5.", "Jekuthiel Ginsburg, <a href=\"/A000405/a000405.pdf\">Iterated exponentials</a>, Scripta Math., 11 (1945), 340-353. [Annotated scanned copy]", "INRIA Algorithms Project, <a href=\"http://ecs.inria.fr/services/structure?nbr=300\">Encyclopedia of Combinatorial Structures 300</a>"},
 "Formulae" -> {"E.g.f.: -log(1+log(1+log(1+log(1-x))))."},
 "Examples" -> {},
 "CrossReferences" -> {"a(n) = |A039816(n, 1)| (first column of triangle). Cf. A003713, A000268, A000359, A000406, A001765."},
 "Keywords" -> {"nonn"},
 "Offset" -> {1, 2},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {},
 "MathematicaCode" -> {"max = 20; CoefficientList[-Log[1 + Log[1 + Log[1 + Log[1 - x]]]]/x + O[x]^max, x]*Range[max]! (* _Jean-François Alcover_, Feb 07 2016 *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 "PARI" -> {"T(n, k) = if(k==1, (n-1)!, sum(j=1, n, abs(stirling(n, j, 1))*T(j, k-1)));\na(n) = T(n, 4); \\\\ _Seiichi Manyama_, Feb 11 2022", "my(x='x+O('x^40)); Vec(serlaplace(-log(1+log(1+log(1+log(1-x)))))); \\\\ _Michel Marcus_, Feb 11 2022"}
|>,
 "CrossReferenceIDs" -> {"A000268", "A000359", "A000406", "A001765", "A003713", "A039816"},
 "PureFunction" -> Function[n, n!*SeriesCoefficient[-Log[1 + Log[1 + Log[1 + Log[1 - x]]]]/x, {x, 0, n - 1}]],
 "LLMComment" -> "n! * coefficient of x^(n-1) in -Log[1+Log[1+Log[1+Log[1-x]]]]/x.",
 "SequenceClassification" -> "Analytic",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 20
|>]
|>