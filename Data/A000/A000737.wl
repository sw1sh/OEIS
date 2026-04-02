<|
 "ID" -> "A000737",
 "FormerIDs" -> {},
 "Revision" -> 52,
 "LastModified" -> "Nov 10 2025 21:50:37",
 "Sequence" -> {1, 3, 8, 21, 60, 197, 756, 3367, 17136, 98153, 624804, 4375283, 33424512, 276622829, 2465449252, 23543304919, 239810132288, 2595353815825, 29740563986500, 359735190398875, 4580290700420064, 61233976084442741},
 "Name" -> "Boustrophedon transform of natural numbers, cf. A000027.",
 "Comments" -> {},
 "References" -> {},
 "Links" -> {"Reinhard Zumkeller, <a href=\"/A000737/b000737.txt\">Table of n, a(n) for n = 0..400</a>", "Peter Luschny, <a href=\"https://oeis.org/wiki/User:Peter_Luschny/SeidelTransform\">An old operation on sequences: the Seidel transform</a>", "J. Millar, N. J. A. Sloane and N. E. Young, A new operation on sequences: the Boustrophedon transform, J. Combin. Theory, 17A 44-54 1996 (<a href=\"http://neilsloane.com/doc/bous.txt\">Abstract</a>, <a href=\"http://neilsloane.com/doc/bous.pdf\">pdf</a>, <a href=\"http://neilsloane.com/doc/bous.ps\">ps</a>).", "N. J. A. Sloane, <a href=\"/transforms.txt\">Transforms</a>", "Wikipedia, <a href=\"https://en.wikipedia.org/wiki/Boustrophedon_transform\">Boustrophedon transform</a>", "<a href=\"/index/Bo#boustrophedon\">Index entries for sequences related to boustrophedon transform</a>"},
 "Formulae" -> {"E.g.f.: (1 + x)*(tan x + sec x)*exp(x).", "a(n) ~ n! * (Pi + 2)*exp(Pi/2)*2^(n+1)/Pi^(n+1). - _Vaclav Kotesovec_, Oct 02 2013"},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A231179."},
 "Keywords" -> {"nonn"},
 "Offset" -> {0, 2},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {},
 "MathematicaCode" -> {"CoefficientList[Series[(1+x)*(Tan[x]+1/Cos[x])* E^x, {x, 0, 20}], x]* Range[0, 20]! (* _Vaclav Kotesovec_, Oct 02 2013 *)", "t[n_, 0] := n + 1; t[n_, k_] := t[n, k] = t[n, k - 1] + t[n - 1, n - k]; a[n_] := t[n, n]; Array[a, 30, 0] (* _Jean-François Alcover_, Feb 12 2016 *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 "SageMath" -> {"# Algorithm of L. Seidel (1877)\ndef A000737_list(n) :\nR = []; A = {-1:0, 0:0}\nk = 0; e = 1\nfor i in range(n) :\nAm = i+1\nA[k + e] = 0\ne = -e\nfor j in (0..i) :\nAm += A[k]\nA[k] = Am\nk += e\n# To trace the algorithm remove the comment sign.\n# print([A[z] for z in (-i//2..i//2)])\nR.append(A[e*i//2])\nreturn R\nA000737_list(10) # _Peter Luschny_, Jun 02 2012"},
 "Haskell" -> {"a000737 n = sum $ zipWith (*) (a109449_row n) [1..]\n-- _Reinhard Zumkeller_, Nov 05 2013"},
 "Python" -> {"from itertools import count, accumulate, islice\ndef A000737_gen(): # generator of terms\nblist = tuple()\nfor i in count(1):\nyield (blist := tuple(accumulate(reversed(blist),initial=i)))[-1]\nA000737_list = list(islice(A000737_gen(),40)) # _Chai Wah Wu_, Jun 12 2022"}
|>,
 "CrossReferenceIDs" -> {"A231179"},
 "PureFunction" -> Function[n, With[{terms = CoefficientList[Series[(1 + x)*(Tan[x] + 1/Cos[x])*E^x, {x, 0, n + 1}], x]*Range[0, n + 1]!}, terms[[n + 1]]]],
 "LLMComment" -> "Boustrophedon transform of natural numbers, computed via coefficient extraction from the e.g.f. (1+x)(tan x + sec x)exp(x).",
 "SequenceClassification" -> "Combinatorial",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 22
|>]
|>