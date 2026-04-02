<|
 "ID" -> "A000733",
 "FormerIDs" -> {},
 "Revision" -> 46,
 "LastModified" -> "Nov 10 2025 21:50:37",
 "Sequence" -> {1, 2, 4, 10, 30, 101, 394, 1760, 8970, 51368, 326991, 2289669, 17491625, 144760655, 1290204758, 12320541392, 125496010615, 1358185050788, 15563654383395, 188254471337718, 2396930376564860, 32044598671291610},
 "Name" -> "Boustrophedon transform of partition numbers 1, 1, 1, 2, 3, 5, 7, ...",
 "Comments" -> {},
 "References" -> {},
 "Links" -> {"John Cerkan, <a href=\"/A000733/b000733.txt\">Table of n, a(n) for n = 0..482</a>", "Peter Luschny, <a href=\"https://oeis.org/wiki/User:Peter_Luschny/SeidelTransform\">An old operation on sequences: the Seidel transform</a>.", "J. Millar, N. J. A. Sloane and N. E. Young, A new operation on sequences: the Boustrophedon transform, J. Combin. Theory, 17A (1996) 44-54 (<a href=\"http://neilsloane.com/doc/bous.txt\">Abstract</a>, <a href=\"http://neilsloane.com/doc/bous.pdf\">pdf</a>, <a href=\"http://neilsloane.com/doc/bous.ps\">ps</a>).", "N. J. A. Sloane, <a href=\"/transforms.txt\">Transforms</a>.", "Wikipedia, <a href=\"https://en.wikipedia.org/wiki/Boustrophedon_transform\">Boustrophedon transform</a>.", "<a href=\"/index/Bo#boustrophedon\">Index entries for sequences related to boustrophedon transform</a>"},
 "Formulae" -> {},
 "Examples" -> {"The array begins:", "1", "1  ->   2", "4  <-   3  <-   1", "2  ->   6  ->   9  ->  10", "30  <-  28  <-  22  <-  13  <-   3", "- _John Cerkan_, Jan 26 2017"},
 "CrossReferences" -> {"Cf. A000041, A000751, A109449, A230957."},
 "Keywords" -> {"nonn"},
 "Offset" -> {0, 2},
 "Author" -> "_N. J. A. Sloane_, _Simon Plouffe_",
 "Extensions" -> {},
 "MathematicaCode" -> {"t[n_, 0] := If[n == 0, 1, PartitionsP[n-1]]; t[n_, k_] := t[n, k] = t[n, k - 1] + t[n-1, n-k]; a[n_] := t[n, n]; Array[a, 30, 0] (* _Jean-François Alcover_, Feb 12 2016 *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 "Haskell" -> {"a000733 n = sum $ zipWith (*) (a109449_row n) (1 : a000041_list)\n-- _Reinhard Zumkeller_, Nov 04 2013"},
 "Python" -> {"from itertools import count, accumulate, islice\nfrom sympy import npartitions\ndef A000733_gen(): # generator of terms\nyield 1\nblist = (1,)\nfor i in count(0):\nyield (blist := tuple(accumulate(reversed(blist),initial=npartitions(i))))[-1]\nA000733_list = list(islice(A000733_gen(),40)) # _Chai Wah Wu_, Jun 12 2022"}
|>,
 "CrossReferenceIDs" -> {"A000041", "A000751", "A109449", "A230957"},
 "PureFunction" -> Function[n, Module[{t}, t[m_, 0] := If[m == 0, 1, PartitionsP[m - 1]]; t[m_, k_] := t[m, k] = t[m, k - 1] + t[m - 1, m - k]; t[n, n]]],
 "LLMComment" -> "Boustrophedon transform of partition numbers, computed via a triangular recurrence where each row alternately sums forward and backward.",
 "SequenceClassification" -> "Combinatorial",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 22
|>]
|>