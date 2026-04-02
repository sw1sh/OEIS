<|
 "ID" -> "A000734",
 "FormerIDs" -> {},
 "Revision" -> 46,
 "LastModified" -> "Nov 10 2025 21:50:37",
 "Sequence" -> {1, 2, 5, 15, 49, 177, 715, 3255, 16689, 95777, 609875, 4270695, 32624329, 269995377, 2406363835, 22979029335, 234062319969, 2533147494977, 29027730898595, 351112918079175, 4470508510495609, 59766296291090577},
 "Name" -> "Boustrophedon transform of 1,1,2,4,8,16,32,...",
 "Comments" -> {"Binomial transform of A062272. - _Paul Barry_, Jan 21 2005"},
 "References" -> {},
 "Links" -> {"Reinhard Zumkeller, <a href=\"/A000734/b000734.txt\">Table of n, a(n) for n = 0..400</a>", "Peter Luschny, <a href=\"https://oeis.org/wiki/User:Peter_Luschny/SeidelTransform\">An old operation on sequences: the Seidel transform</a>", "J. Millar, N. J. A. Sloane and N. E. Young, A new operation on sequences: the Boustrophedon transform, J. Combin. Theory, 17A (1996) 44-54 (<a href=\"http://neilsloane.com/doc/bous.txt\">Abstract</a>, <a href=\"http://neilsloane.com/doc/bous.pdf\">pdf</a>, <a href=\"http://neilsloane.com/doc/bous.ps\">ps</a>).", "N. J. A. Sloane, <a href=\"/transforms.txt\">Transforms</a>.", "Wikipedia, <a href=\"https://en.wikipedia.org/wiki/Boustrophedon_transform\">Boustrophedon transform</a>.", "<a href=\"/index/Bo#boustrophedon\">Index entries for sequences related to boustrophedon transform</a>"},
 "Formulae" -> {"E.g.f.: (1 + exp(2*x))*(sec(x) + tan(x))/2. - _Paul Barry_, Jan 21 2005", "a(n) ~ n! * (1 + exp(Pi)) * (2/Pi)^(n+1). - _Vaclav Kotesovec_, Oct 07 2013"},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A109449, A000079, A000752."},
 "Keywords" -> {"nonn"},
 "Offset" -> {0, 2},
 "Author" -> "_N. J. A. Sloane_, _Simon Plouffe_",
 "Extensions" -> {},
 "MathematicaCode" -> {"CoefficientList[Series[(1+E^(2*x))*(Sec[x]+Tan[x])/2, {x, 0, 20}], x]* Range[0, 20]! (* _Vaclav Kotesovec_, Oct 07 2013 *)", "t[n_, 0] := If[n == 0, 1, 2^(n-1)]; t[n_, k_] := t[n, k] = t[n, k-1] + t[n - 1, n-k]; a[n_] := t[n, n]; Array[a, 30, 0] (* _Jean-François Alcover_, Feb 12 2016 *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 "SageMath" -> {"# Algorithm of L. Seidel (1877)\ndef A000734_list(n) :\nA = {-1:0, 0:1}; R = []\nk = 0; e = 1; Bm = 1\nfor i in range(n) :\nAm = Bm\nA[k + e] = 0\ne = -e\nfor j in (0..i) :\nAm += A[k]\nA[k] = Am\nk += e\nBm += Bm\nR.append(A[e*i//2]/2)\nreturn R\nA000734_list(22) # _Peter Luschny_, Jun 02 2012"},
 "Haskell" -> {"a000734 n = sum $ zipWith (*) (a109449_row n) (1 : a000079_list)\n-- _Reinhard Zumkeller_, Nov 04 2013"},
 "Python" -> {"from itertools import count, accumulate, islice\ndef A000734_gen(): # generator of terms\nyield 1\nblist, m = (1,), 1\nwhile True:\nyield (blist := tuple(accumulate(reversed(blist),initial=m)))[-1]\nm *= 2\nA000734_list = list(islice(A000734_gen(),40)) # _Chai Wah Wu_, Jun 12 2022"}
|>,
 "CrossReferenceIDs" -> {"A000079", "A000752", "A109449"},
 "PureFunction" -> Function[n, With[{terms = CoefficientList[Series[(1 + E^(2*x))*((Sec[x] + Tan[x])/2), {x, 0, n + 1}], x]}, Round[terms[[n + 1]]*n!]]],
 "LLMComment" -> "Boustrophedon transform of powers of 2 (with initial 1); computed via the e.g.f. (1+exp(2x))(sec(x)+tan(x))/2 by extracting the n-th coefficient and multiplying by n!.",
 "SequenceClassification" -> "Combinatorial",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 22
|>]
|>