<|
 "ID" -> "A000697",
 "FormerIDs" -> {},
 "Revision" -> 52,
 "LastModified" -> "Nov 10 2025 21:50:37",
 "Sequence" -> {1, 2, 7, 26, 89, 316, 1243, 5564, 28321, 162160, 1032051, 7226636, 55206161, 456886912, 4072080587, 38885496092, 396084390849, 4286637591872, 49121248360291, 594159600856332, 7565074996215025, 101137602761945440},
 "Name" -> "Boustrophedon transform of 1, 1, 4, 9, 16, ...",
 "Comments" -> {},
 "References" -> {},
 "Links" -> {"Reinhard Zumkeller, <a href=\"/A000697/b000697.txt\">Table of n, a(n) for n = 0..400</a>", "Peter Luschny, <a href=\"https://oeis.org/wiki/User:Peter_Luschny/SeidelTransform\">An old operation on sequences: the Seidel transform</a>.", "J. Millar, N. J. A. Sloane and N. E. Young, A new operation on sequences: the Boustrophedon transform, J. Combin. Theory, 17A (1996), 44-54 (<a href=\"http://neilsloane.com/doc/bous.txt\">Abstract</a>, <a href=\"http://neilsloane.com/doc/bous.pdf\">pdf</a>, <a href=\"http://neilsloane.com/doc/bous.ps\">ps</a>).", "N. J. A. Sloane, <a href=\"/transforms.txt\">Transforms</a>.", "Wikipedia, <a href=\"https://en.wikipedia.org/wiki/Boustrophedon_transform\">Boustrophedon transform</a>.", "<a href=\"/index/Bo#boustrophedon\">Index entries for sequences related to boustrophedon transform</a>"},
 "Formulae" -> {"E.g.f.: (1 + exp(x)*x*(1 + x))*(sec(x) + tan(x)). - _Sergei N. Gladkovskii_, Oct 29 2014", "a(n) ~ n! * (4 + exp(Pi/2)*Pi*(2 + Pi)) * 2^n / Pi^(n+1). - _Vaclav Kotesovec_, Jun 12 2015"},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A000290, A000745, A109449."},
 "Keywords" -> {"nonn"},
 "Offset" -> {0, 2},
 "Author" -> "_N. J. A. Sloane_, _Simon Plouffe_",
 "Extensions" -> {},
 "MathematicaCode" -> {"t[n_, 0] := If[n==0, 1, n^2]; t[n_, k_] := t[n, k] = t[n, k-1]+t[n-1, n-k]; a[n_] := t[n, n]; Array[a, 30, 0] (* _Jean-François Alcover_, Feb 12 2016 *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 "Haskell" -> {"a000697 n = sum $ zipWith (*) (a109449_row n) (1 : tail a000290_list)\n-- _Reinhard Zumkeller_, Nov 04 2013"},
 "Python" -> {"from itertools import accumulate, count, islice\ndef A000697_gen(): # generator of terms\nyield 1\nblist, m = (1,), 1\nfor i in count(1):\nyield (blist := tuple(accumulate(reversed(blist),initial=m)))[-1]\nm += 2*i+1\nA000697_list = list(islice(A000697_gen(),40)) # _Chai Wah Wu_, Jun 12 2022"}
|>,
 "CrossReferenceIDs" -> {"A000290", "A000745", "A109449"},
 "PureFunction" -> Function[n, Module[{t}, t[n_, 0] := If[n == 0, 1, n^2]; t[n_, k_] := t[n, k] = t[n, k - 1] + t[n - 1, n - k]; t[n, n]]],
 "LLMComment" -> "Boustrophedon transform of the sequence 1,1,4,9,16,...; computed via the triangle recurrence where t[n,0]=n^2 (or 1 for n=0) and t[n,k]=t[n,k-1]+t[n-1,n-k], returning the diagonal t[n,n].",
 "SequenceClassification" -> "Combinatorial",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 22
|>]
|>