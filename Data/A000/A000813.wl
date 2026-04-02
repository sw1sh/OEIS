<|
 "ID" -> "A000813",
 "FormerIDs" -> {},
 "Revision" -> 25,
 "LastModified" -> "Dec 30 2017 14:32:21",
 "Sequence" -> {1, 1, 15, 47, 1185, 6241, 230895, 1704527, 83860545, 796079041, 48942778575, 567864586607, 41893214676705, 574448847467041, 49441928730798255, 782259922208550287, 76946148390480577665, 1379749466246228538241},
 "Name" -> "Expansion of (sin x + cos x)/cos 4x.",
 "Comments" -> {},
 "References" -> {},
 "Links" -> {"R. J. Mathar, <a href=\"/A000813/b000813.txt\">Table of n, a(n) for n = 0..200</a>"},
 "Formulae" -> {"a(n) = -(-1)^floor(n/2)*Re(2*I*(1+sum_{j=0..n}(binomial(n,j)*Li_{-j}(I)*4^j))). - _Peter Luschny_, Apr 29 2013"},
 "Examples" -> {},
 "CrossReferences" -> {"a(2n) = A001728(n). Cf. A006873, A156201, A156205."},
 "Keywords" -> {"nonn"},
 "Offset" -> {0, 3},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {},
 "MathematicaCode" -> {"a[n_] := 2*(-1)^Floor[n/2]*Im[Sum[4^j*Binomial[n, j]*PolyLog[-j, I], {j, 0, n}]]; Table[a[n], {n, 0, 17}] (* _Jean-François Alcover_, Apr 30 2013, after _Peter Luschny_ *)", "With[{nn=20},CoefficientList[Series[(Sin[x]+Cos[x])/Cos[4x],{x,0,nn}],x] Range[0,nn]!] (* _Harvey P. Dale_, Dec 12 2013 *)"},
 "MapleCode" -> {"p := proc(n) local j; 2*I*(1+add(binomial(n,j)*polylog(-j,I)*4^j, j=0..n)) end:  A000813 := n -> -(-1)^iquo(n,2)*Re(p(n));", "seq(A000813(i),i=0..11);  # _Peter Luschny_, Apr 29 2013"},
 "OtherCode" -> <|
 "PARI" -> {"x='x+O('x^66); Vec(serlaplace((sin(x)+cos(x))/cos(4*x))) \\\\ _Joerg Arndt_, Apr 30 2013"}
|>,
 "CrossReferenceIDs" -> {"A001728", "A006873", "A156201", "A156205"},
 "PureFunction" -> Function[n, With[{nn = n + 1}, (CoefficientList[Series[(Sin[x] + Cos[x])/Cos[4*x], {x, 0, nn}], x]*Range[0, nn]!)[[n + 1]]]],
 "LLMComment" -> "Coefficients of the EGF (sin x + cos x)/cos(4x), computed via series expansion and extracting the n-th term scaled by n!.",
 "SequenceClassification" -> "Analytic",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 18
|>]
|>