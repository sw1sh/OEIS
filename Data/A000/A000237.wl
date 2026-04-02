<|
 "ID" -> "A000237",
 "FormerIDs" -> {"M2754", "N1107"},
 "Revision" -> 28,
 "LastModified" -> "Nov 05 2025 15:35:22",
 "Sequence" -> {0, 1, 1, 3, 8, 26, 84, 297, 1066, 3976, 15093, 58426, 229189, 910127, 3649165, 14756491, 60103220, 246357081, 1015406251, 4205873378, 17497745509, 73084575666, 306352303774, 1288328048865, 5433980577776, 22982025183983},
 "Name" -> "Number of mixed Husimi trees with n nodes; or rooted polygonal cacti with bridges.",
 "Comments" -> {},
 "References" -> {"N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"Christian G. Bower, <a href=\"/A000237/b000237.txt\">Table of n, a(n) for n=0..500</a>", "C. G. Bower, <a href=\"/transforms2.html\">Transforms (2)</a>", "G. W. Ford and G. E. Uhlenbeck, <a href=\"https://www.jstor.org/stable/89494\">Combinatorial problems in the theory of graphs III</a>, Proc. Nat. Acad. Sci. USA, 42 (1956), 529-535.", "N. J. A. Sloane, <a href=\"/transforms.txt\">Transforms</a>", "<a href=\"/index/Ca#cacti\">Index entries for sequences related to cacti</a>", "<a href=\"/index/Ro#rooted\">Index entries for sequences related to rooted trees</a>", "<a href=\"/index/Tra#trees\">Index entries for sequences related to trees</a>"},
 "Formulae" -> {"Shifts left under transform T where Ta = EULER(BIK(a)). [See Transforms links.] - _Christian G. Bower_, Nov 15 1998"},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A000083, A000314, A035082, A035349-A035357."},
 "Keywords" -> {"nonn", "eigen", "nice", "easy"},
 "Offset" -> {0, 4},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"More terms from _Christian G. Bower_, Nov 15 1998"},
 "MathematicaCode" -> {},
 "MapleCode" -> {},
 "OtherCode" -> <|
 "PARI" -> {"BIK(p)={(1/(1-p) + (1+p)/subst(1-p, x, x^2))/2}\nEulerT(v)={Vec(exp(x*Ser(dirmul(v,vector(#v,n,1/n))))-1, -#v)}\nseq(n)={my(v=[0]); for(n=1, n, v=concat([0,1], EulerT(Vec(BIK(Ser(v))-1)))); v} \\\\ _Andrew Howroyd_, Aug 30 2018"}
|>,
 "CrossReferenceIDs" -> {"A000083", "A000314", "A035082", "A035349", "A035357"},
 "LLMComment" -> "Number of mixed Husimi trees with n nodes; translated from the PARI iterative definition using BIK and Euler transform.",
 "SequenceClassification" -> "Combinatorial",
 "PureFunction" -> Function[n, Module[{v = {0}, bik, eulerT, m}, bik[p_] := Module[{c = CoefficientList[p, x], a, res}, m = Length[c] - 1; a[j_] := If[1 <= j <= m, c[[j + 1]], 0]; res = Table[(a[k] + If[EvenQ[k], Sum[a[j], {j, 1, k/2}], 0] + If[k == 1, 1, 0])/2, {k, 1, m}]; res]; eulerT[w_List] := Module[{u, M, a}, M = Length[w]; u = Table[Sum[If[Divisible[k, d], w[[k/d]], 0]/d, {d, 1, k}], {k, 1, M}]; a = ConstantArray[0, M]; Do[a[[k]] = (u[[k]] + Sum[j*a[[j]]*u[[k - j]], {j, 1, k - 1}])/k, {k, 1, M}]; a]; Do[v = Join[{0, 1}, eulerT[bik[Sum[v[[k + 1]]*x^k, {k, 0, Length[v] - 1}]]]], {n}]; v[[n + 1]]]]
|>