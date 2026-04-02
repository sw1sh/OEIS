<|
 "ID" -> "A000764",
 "FormerIDs" -> {},
 "Revision" -> 30,
 "LastModified" -> "Jun 12 2022 12:23:09",
 "Sequence" -> {1, 2, 5, 16, 60, 258, 1247, 6686, 39371, 252688, 1756920, 13168178, 105949517, 911834394, 8367625793, 81642384468, 844718036940, 9245285569526, 106790005796627, 1298920385093126, 16602066548692623},
 "Name" -> "Boustrophedon transform of Bell numbers.",
 "Comments" -> {},
 "References" -> {},
 "Links" -> {"John Cerkan, <a href=\"/A000764/b000764.txt\">Table of n, a(n) for n = 0..482</a>", "J. Millar, N. J. A. Sloane and N. E. Young, A new operation on sequences: the Boustrophedon transform, J. Combin. Theory, 17A (1996) 44-54 (<a href=\"http://neilsloane.com/doc/bous.txt\">Abstract</a>, <a href=\"http://neilsloane.com/doc/bous.pdf\">pdf</a>, <a href=\"http://neilsloane.com/doc/bous.ps\">ps</a>).", "N. J. A. Sloane, <a href=\"/transforms.txt\">Transforms</a>.", "<a href=\"/index/Bo#boustrophedon\">Index entries for sequences related to boustrophedon transform</a>"},
 "Formulae" -> {"E.g.f.: (tan(x) + sec(x))*exp(exp(x) - 1)."},
 "Examples" -> {"The array begins:", "1", "1  ->   2", "5  <-   4  <-   2", "5  ->  10  ->  14  ->  16", "60  <-  55  <-  45  <-  31  <-  15", "- _John Cerkan_, Feb 02 2017"},
 "CrossReferences" -> {"Cf. A000110."},
 "Keywords" -> {"nonn"},
 "Offset" -> {0, 2},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {},
 "MathematicaCode" -> {"t[n_, 0] := BellB[n]; t[n_, k_] := t[n, k] = t[n, k - 1] + t[n - 1, n - k]; a[n_] := t[n, n]; Array[a, 30, 0] (* _Jean-François Alcover_, Feb 12 2016 *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 "Python" -> {"from itertools import accumulate, islice\ndef A000764_gen(): # generator of terms\nblist, alist = (1,2), (1,)\nyield from blist\nwhile True:\nyield (blist := tuple(accumulate(reversed(blist),initial=(alist := list(accumulate(alist, initial=alist[-1])))[-1])))[-1]\nA000764_list = list(islice(A000764_gen(),40)) # _Chai Wah Wu_, Jun 12 2022"}
|>,
 "CrossReferenceIDs" -> {"A000110"},
 "PureFunction" -> Function[n, Module[{t}, t[m_, 0] := BellB[m]; t[m_, k_] := t[m, k] = t[m, k - 1] + t[m - 1, m - k]; t[n, n]]],
 "LLMComment" -> "Boustrophedon transform of Bell numbers, computed via the triangular recurrence t[n,k] = t[n,k-1] + t[n-1,n-k] with t[n,0] = BellB[n], returning the diagonal t[n,n].",
 "SequenceClassification" -> "Combinatorial",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 21
|>]
|>