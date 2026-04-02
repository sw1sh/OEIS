<|
 "ID" -> "A000718",
 "FormerIDs" -> {},
 "Revision" -> 43,
 "LastModified" -> "Nov 10 2025 21:50:37",
 "Sequence" -> {1, 2, 6, 20, 65, 226, 883, 3947, 20089, 115036, 732171, 5126901, 39165917, 324138010, 2888934623, 27587288507, 281001801969, 3041152133848, 34849036364659, 421526126267265, 5367037330561365, 71752003756908550},
 "Name" -> "Boustrophedon transform of triangular numbers 1,1,3,6,10,...",
 "Comments" -> {},
 "References" -> {},
 "Links" -> {"Reinhard Zumkeller, <a href=\"/A000718/b000718.txt\">Table of n, a(n) for n = 0..400</a>", "Peter Luschny, <a href=\"https://oeis.org/wiki/User:Peter_Luschny/SeidelTransform\">An old operation on sequences: the Seidel transform</a>", "J. Millar, N. J. A. Sloane and N. E. Young, A new operation on sequences: the Boustrophedon transform, J. Combin. Theory, 17A 44-54 1996 (<a href=\"http://neilsloane.com/doc/bous.txt\">Abstract</a>, <a href=\"http://neilsloane.com/doc/bous.pdf\">pdf</a>, <a href=\"http://neilsloane.com/doc/bous.ps\">ps</a>).", "N. J. A. Sloane, <a href=\"/transforms.txt\">Transforms</a>.", "Wikipedia, <a href=\"https://en.wikipedia.org/wiki/Boustrophedon_transform\">Boustrophedon transform</a>.", "<a href=\"/index/Bo#boustrophedon\">Index entries for sequences related to boustrophedon transform</a>"},
 "Formulae" -> {"E.g.f.: (sec(x) + tan(x))*(exp(x)*(x + 1/2*x^2) + 1). - _Sergei N. Gladkovskii_, Oct 30 2014", "a(n) ~ n! * (8 + exp(Pi/2)*Pi*(4+Pi)) * 2^(n-1) / Pi^(n+1). - _Vaclav Kotesovec_, Jun 12 2015"},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A109449, A000217, A000746."},
 "Keywords" -> {"nonn"},
 "Offset" -> {0, 2},
 "Author" -> "_N. J. A. Sloane_, _Simon Plouffe_",
 "Extensions" -> {},
 "MathematicaCode" -> {"t[n_, 0] := If[n == 0, 1, n*(n+1)/2]; t[n_, k_] := t[n, k] = t[n, k-1] + t[n-1, n-k]; a[n_] := t[n, n]; Array[a, 30, 0] (* _Jean-François Alcover_, Feb 12 2016 *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 "Haskell" -> {"a000718 n = sum $ zipWith (*) (a109449_row n) (1 : tail a000217_list)\n-- _Reinhard Zumkeller_, Nov 04 2013"},
 "Python" -> {"from itertools import accumulate, count, islice\ndef A000718_gen(): # generator of terms\nyield 1\nblist, c = (1,), 1\nfor i in count(2):\nyield (blist := tuple(accumulate(reversed(blist),initial=c)))[-1]\nc += i\nA000718_list = list(islice(A000718_gen(),30)) # _Chai Wah Wu_, Jun 11 2022"}
|>,
 "CrossReferenceIDs" -> {"A000217", "A000746", "A109449"},
 "PureFunction" -> Function[n, Module[{t}, t[m_, 0] := If[m == 0, 1, m*((m + 1)/2)]; t[m_, k_] := t[m, k] = t[m, k - 1] + t[m - 1, m - k]; t[n, n]]],
 "LLMComment" -> "Boustrophedon transform of triangular numbers, computed via the T(n,k) triangle recurrence where T(n,0) = n*(n+1)/2 (or 1 for n=0) and T(n,k) = T(n,k-1) + T(n-1,n-k), returning the diagonal T(n,n).",
 "SequenceClassification" -> "Combinatorial",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 22
|>]
|>