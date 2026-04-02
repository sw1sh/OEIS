<|
 "ID" -> "A000751",
 "FormerIDs" -> {},
 "Revision" -> 35,
 "LastModified" -> "Nov 10 2025 21:50:37",
 "Sequence" -> {1, 2, 5, 14, 42, 143, 555, 2485, 12649, 72463, 461207, 3229622, 24671899, 204185616, 1819837153, 17378165240, 177012514388, 1915724368181, 21952583954117, 265533531724484, 3380877926676504, 45199008472762756},
 "Name" -> "Boustrophedon transform of partition numbers.",
 "Comments" -> {},
 "References" -> {},
 "Links" -> {"John Cerkan, <a href=\"/A000751/b000751.txt\">Table of n, a(n) for n = 0..482</a>", "Peter Luschny, <a href=\"https://oeis.org/wiki/User:Peter_Luschny/SeidelTransform\">An old operation on sequences: the Seidel transform</a>", "J. Millar, N. J. A. Sloane and N. E. Young, A new operation on sequences: the Boustrophedon transform, J. Combin. Theory, 17A (1996) 44-54 (<a href=\"http://neilsloane.com/doc/bous.txt\">Abstract</a>, <a href=\"http://neilsloane.com/doc/bous.pdf\">pdf</a>, <a href=\"http://neilsloane.com/doc/bous.ps\">ps</a>).", "N. J. A. Sloane, <a href=\"/transforms.txt\">Transforms</a>", "Wikipedia, <a href=\"http://en.wikipedia.org/wiki/Boustrophedon_transform\">Boustrophedon_transform</a>", "<a href=\"/index/Bo#boustrophedon\">Index entries for sequences related to boustrophedon transform</a>"},
 "Formulae" -> {"a(n) = Sum_{k=0..n} A109449(n,k)*A000041(k). - _Reinhard Zumkeller_, Nov 03 2013"},
 "Examples" -> {"The array begins:", "1", "1  ->   2", "5  <-   4  <-   2", "3  ->   8  ->  12  ->  14", "42  <-  39  <-  31  <-  19  <-   5", "- _John Cerkan_, Jan 26 2017"},
 "CrossReferences" -> {"Cf. A000733, A230957."},
 "Keywords" -> {"nonn"},
 "Offset" -> {0, 2},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {},
 "MathematicaCode" -> {"t[n_, 0] := PartitionsP[n]; t[n_, k_] := t[n, k] = t[n, k - 1] + t[n - 1, n - k]; a[n_] := t[n, n]; Array[a, 30, 0] (* _Jean-François Alcover_, Feb 12 2016 *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 "Haskell" -> {"a000751 n = sum $ zipWith (*) (a109449_row n) a000041_list\n-- _Reinhard Zumkeller_, Nov 03 2013"},
 "Python" -> {"from itertools import accumulate, count, islice\nfrom sympy import npartitions\ndef A000751_gen(): # generator of terms\nblist = tuple()\nfor i in count(0):\nyield (blist := tuple(accumulate(reversed(blist),initial=npartitions(i))))[-1]\nA000751_list = list(islice(A000751_gen(),40)) # _Chai Wah Wu_, Jun 12 2022"}
|>,
 "CrossReferenceIDs" -> {"A000733", "A230957"},
 "PureFunction" -> Function[n, Module[{t}, t[m_, 0] := PartitionsP[m]; t[m_, k_] := t[m, k] = t[m, k - 1] + t[m - 1, m - k]; t[n, n]]],
 "LLMComment" -> "Boustrophedon transform of partition numbers, computed via a triangular recurrence where each row alternately sums forward and backward.",
 "SequenceClassification" -> "Combinatorial",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 22
|>]
|>