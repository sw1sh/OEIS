<|
 "ID" -> "A000756",
 "Sequence" -> {1, 2, 3, 5, 13, 41, 157, 699, 3561, 20401, 129881, 909523, 6948269, 57504201, 512516565, 4894172027, 49851629137, 539521049441, 6182455849009, 74781598946211, 952148890494165, 12729293006112121, 178281831561868013, 2610447997549024075, 39884707439721543353},
 "Name" -> "Boustrophedon transform of sequence 1,1,0,0,0,0,...",
 "Comments" -> {},
 "References" -> {},
 "Links" -> {"Reinhard Zumkeller, <a href=\"/A000756/b000756.txt\">Table of n, a(n) for n = 0..400</a>", "S. N. Gladkovskii, <a href=\"https://arxiv.org/abs/1208.2243\">Continued fraction expansion for function sec(x) + tan(x)</a>, arXiv:1208.2243 [math.HO], 2012.", "S. N. Gladkovskii, <a href=\"https://www.researchgate.net/publication/232870963\">On the continued fraction expansion for functions 1/sin(x) + cot(x) and sec(x) + tan(x)</a>, 2012.", "Peter Luschny, <a href=\"https://oeis.org/wiki/User:Peter_Luschny/SeidelTransform\">An old operation on sequences: the Seidel transform</a>.", "J. Millar, N. J. A. Sloane and N. E. Young, A new operation on sequences: the Boustrophedon transform, J. Combin. Theory, 17A (1996) 44-54 (<a href=\"http://neilsloane.com/doc/bous.txt\">Abstract</a>, <a href=\"http://neilsloane.com/doc/bous.pdf\">pdf</a>, <a href=\"http://neilsloane.com/doc/bous.ps\">ps</a>).", "Ludwig Seidel, <a href=\"https://www.zobodat.at/pdf/Sitz-Ber-Akad-Muenchen-math-Kl_1877_0157-0187.pdf\">Über eine einfache Entstehungsweise der Bernoulli'schen Zahlen und einiger verwandten Reihen</a>, Sitzungsberichte der mathematisch-physikalischen Classe der königlich bayerischen Akademie der Wissenschaften zu München, volume 7 (1877), 157-187. [Access through <a href=\"https://de.wikipedia.org/wiki/ZOBODAT\">ZOBODAT</a>]", "N. J. A. Sloane, <a href=\"/transforms.txt\">Transforms</a>.", "Wikipedia, <a href=\"https://en.wikipedia.org/wiki/Boustrophedon_transform\">Boustrophedon transform</a>.", "<a href=\"/index/Bo#boustrophedon\">Index entries for sequences related to boustrophedon transform</a>"},
 "Formulae" -> {"E.g.f.: (1 + x)*(tan(x) + sec(x)).", "From _Sergei N. Gladkovskii_ Dec 03 2012 (Start)", "E.g.f.: (1 + x)*(1 + x/U(0)); U(k) = 4*k + 1 - x/(2 - x/(4*k + 3 + x/(2 + x/U(k+1) ))); (continued fraction, 4-step).", "E.g.f.: (1 + x)*(1 + 2*x/(U(0) - x)), where U(k) = 4*k + 2 - x^2/U(k+1); (continued fraction, 1-step). (End)", "a(n) ~ n! * (Pi + 2)*(2/Pi)^(n+1). - _Vaclav Kotesovec_, Oct 02 2013", "For n > 0: a(n) = A000111(n) + n*A000111(n-1). - _Reinhard Zumkeller_, Nov 03 2013"},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A109449."},
 "Keywords" -> {"nonn"},
 "Offset" -> {0, 2},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {},
 "MathematicaCode" -> {"CoefficientList[Series[(1+x)*(Tan[x]+1/Cos[x]), {x, 0, 20}], x]* Range[0, 20]! (* _Vaclav Kotesovec_, Oct 02 2013 *)", "t[n_, 0] := If[n < 2, 1, 0]; t[n_, k_] := t[n, k] = t[n, k - 1] + t[n - 1, n - k]; a[n_] := t[n, n]; Array[a, 30, 0] (* _Jean-François Alcover_, Feb 12 2016 *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 "SageMath" -> {"# Algorithm of L. Seidel (1877)\ndef A000756_list(n) :\nR = []; A = {-1:1, 0:1}; k = 0; e = 1\nfor i in (0..n) :\nAm = 0; A[k + e] = 0; e = -e\nfor j in (0..i) : Am += A[k]; A[k] = Am; k += e\nR.append(A[-i//2] if i%2 == 0 else A[i//2])\nreturn R\nA000756_list(22) # _Peter Luschny_, May 27 2012"},
 "PARI" -> {"my(x='x+O('x^30)); Vec(serlaplace((1+x)*(tan(x)+ 1/cos(x)))) /* _Joerg Arndt_, May 28 2012 */"},
 "Haskell" -> {"a000756 n = sum $ zipWith (*) (a109449_row n) (1 : 1 : [0, 0 ..])\n-- _Reinhard Zumkeller_, Nov 03 2013"},
 "Python" -> {"from itertools import islice, accumulate\ndef A000756_gen(): # generator of terms\nyield from (1,2)\nblist = (1,2)\nwhile True:\nyield (blist:=tuple(accumulate(reversed(blist),initial=0)))[-1]\nA000756_list = list(islice(A000756_gen(),40)) # _Chai Wah Wu_, Jun 09-11 2022"}
|>,
 "FormerIDs" -> {"#65", "Sep", "24", "2025", "04:27:52"},
 "CrossReferenceIDs" -> {"A109449"},
 "PureFunction" -> Function[n, Range[0, n]!*CoefficientList[Series[(1 + x)*(Tan[x] + Sec[x]), {x, 0, n + 1}], x][[n + 1]]],
 "LLMComment" -> "Boustrophedon transform of (1,1,0,0,...); computes a(n) as the n-th coefficient of the e.g.f. (1+x)*(tan(x)+sec(x)) multiplied by n!",
 "SequenceClassification" -> "Combinatorial"
|>