<|
 "ID" -> "A000612",
 "FormerIDs" -> {"M1712", "N0677"},
 "Revision" -> 72,
 "LastModified" -> "Dec 23 2024 11:38:10",
 "Sequence" -> {1, 2, 6, 40, 1992, 18666624, 12813206169137152, 33758171486592987164087845043830784, 1435913805026242504952006868879460423834904914948818373264705576411070464},
 "Name" -> "Number of P-equivalence classes of switching functions of n or fewer variables, divided by 2.",
 "Comments" -> {"Also number of nonisomorphic sets of nonempty subsets of an n-set.", "Equivalently, number of nonisomorphic fillings of a Venn diagram of n sets. - _Joerg Arndt_, Mar 24 2020", "Number of hypergraphs on n unlabeled nodes. - _Charles R Greathouse IV_, Apr 06 2021"},
 "References" -> {"M. A. Harrison, Introduction to Switching and Automata Theory. McGraw Hill, NY, 1965, p. 153.", "S. Muroga, Threshold Logic and Its Applications. Wiley, NY, 1971, p. 38 Table 2.3.2. - Row 5.", "N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"Alois P. Heinz, <a href=\"/A000612/b000612.txt\">Table of n, a(n) for n = 0..12</a>", "M. A. Harrison, <a href=\"http://dx.doi.org/10.1109/PGEC.1963.263656\">The number of equivalence classes of Boolean functions under groups containing negation</a>, IEEE Trans. Electron. Comput. 12 (1963), 559-561.", "M. A. Harrison, <a href=\"/A000370/a000370.pdf\">The number of equivalence classes of Boolean functions under groups containing negation</a>, IEEE Trans. Electron. Comput. 12 (1963), 559-561. [Annotated scanned copy]", "Geon Lee, Seokbum Yoon, Jihoon Ko, Hyunju Kim, and Kijung Shin, <a href=\"https://arxiv.org/abs/2310.15668\">Hypergraph Motifs and Their Extensions Beyond Binary</a>, arXiv:2310.15668 [cs.SI], 2023.", "Peter H. van der Kamp, <a href=\"https://arxiv.org/abs/2411.18264\">Hypergraphs and homogeneous Lotka-Volterra systems with linear Darboux polynomials</a>, arXiv:2411.18264 [nlin.SI], 2024. See p. 4.", "Wikipedia, <a href=\"https://en.wikipedia.org/wiki/Venn_diagram\">Venn diagram</a>", "<a href=\"/index/Bo#Boolean\">Index entries for sequences related to Boolean functions</a>"},
 "Formulae" -> {"a(n) = A003180(n)/2."},
 "Examples" -> {"Non-isomorphic representatives of the a(2) = 6 set-systems are 0, {1}, {12}, {1}{2}, {1}{12}, {1}{2}{12}. - _Gus Wiseman_, Aug 07 2018"},
 "CrossReferences" -> {"a(n) = A003180(n)/2.", "Cf. A007716, A055621, A058891, A283877, A300913, A306005, A317533, A317757."},
 "Keywords" -> {"nonn", "easy", "nice", "core"},
 "Offset" -> {0, 2},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"More terms from _Vladeta Jovovic_, Feb 23 2000"},
 "MathematicaCode" -> {"sysnorm[{}] := {};sysnorm[m_]:=If[Union@@m!=Range[Max@@Flatten[m]],sysnorm[m/.Rule@@@Table[{(Union@@m)[[i]],i},{i,Length[Union@@m]}]],First[Sort[sysnorm[m,1]]]];sysnorm[m_,aft_]:=If[Length[Union@@m]<=aft,{m},With[{mx=Table[Count[m,i,{2}],{i,Select[Union@@m,#>=aft&]}]},Union@@(sysnorm[#,aft+1]&/@Union[Table[Map[Sort,m/.{par+aft-1->aft,aft->par+aft-1},{0,1}],{par,First/@Position[mx,Max[mx]]}]])]];", "Table[Length[Union[sysnorm/@Subsets[Rest[Subsets[Range[n]]]]]],{n,4}] (* _Gus Wiseman_, Aug 07 2018 *)", "a[n_] := Sum[1/Function[p, Product[Function[c, j^c*c!][Coefficient[p, x, j]], {j, 1, Exponent[p, x]}]][Total[x^l]]*2^(Function[w, Sum[Product[2^GCD[t, l[[i]]], {i, 1, Length[l]}], {t, 1, w}]/w][If[l=={}, 1, LCM @@ l]]), {l, IntegerPartitions[n]}]/2;", "a /@ Range[0, 9] (* _Jean-François Alcover_, Feb 04 2020, after _Alois P. Heinz_ *)"},
 "MapleCode" -> {"a:= n-> add(1/(p-> mul((c-> j^c*c!)(coeff(p, x, j)), j=1..degree(p)))(", "add(x^i, i=l))*2^((w-> add(mul(2^igcd(t, l[i]), i=1..nops(l)),", "t=1..w)/w)(ilcm(l[]))), l=combinat[partition](n))/2:", "seq(a(n), n=0..9);  # _Alois P. Heinz_, Aug 12 2019"},
 "OtherCode" -> <|
 "Python" -> {"def partition(n, I=1):\nyield () if n==0 else (n,)\nfor i in range(I, n//2 + 1):\nfor p in partition(n-i, i):\nyield (i,) + p\ndef a(n):\nimport math, operator, functools\nfracs = [(1<<(sum(functools.reduce(operator.mul, (1<<math.gcd(t, li) for li in l), 1) for t in range(1, w+1))//w), functools.reduce(operator.mul, (j**c*math.factorial(c) for j in range(1, max(l,default=0)+1) for c in (sum(li==j for li in l),)), 1)) for l in partition(n) for w in (math.lcm(*l),)]\nreturn next(iter(sum(x*(m//y) for x, y in fracs)//m//2 for m in (math.lcm(*(z for _, z in fracs)),)))\n[a(n) for n in range(13)] # _Gregory Morse_, Dec 23 2024"}
|>,
 "CrossReferenceIDs" -> {"A003180", "A007716", "A055621", "A058891", "A283877", "A300913", "A306005", "A317533", "A317757"},
 "PureFunction" -> Function[n, Sum[(1/Function[p, Product[Function[c, j^c*c!][Coefficient[p, x, j]], {j, 1, Exponent[p, x]}]][Total[x^l]])*2^Function[w, Sum[Product[2^GCD[t, l[[i]]], {i, 1, Length[l]}], {t, 1, w}]/w][If[l == {}, 1, LCM @@ l]], {l, IntegerPartitions[n]}]/2],
 "LLMComment" -> "Counts P-equivalence classes of switching functions of n or fewer variables divided by 2, using Burnside's lemma over integer partitions of n.",
 "SequenceClassification" -> "Combinatorial",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 9
|>]
|>