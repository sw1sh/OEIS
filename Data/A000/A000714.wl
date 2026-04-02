<|
 "ID" -> "A000714",
 "FormerIDs" -> {"M2777", "N1117"},
 "Revision" -> 39,
 "LastModified" -> "Sep 09 2025 09:41:45",
 "Sequence" -> {1, 3, 9, 21, 47, 95, 186, 344, 620, 1078, 1835, 3045, 4967, 7947, 12534, 19470, 29879, 45285, 67924, 100820, 148301, 216199, 312690, 448738, 639464, 905024, 1272837, 1779237, 2473065, 3418655, 4701611, 6434015, 8763676},
 "Name" -> "Number of partitions of n, with three kinds of 1 and 2 and two kinds of 3,4,5,....",
 "Comments" -> {"Convolution of A000712 and A008619. - _Vaclav Kotesovec_, Aug 18 2015"},
 "References" -> {"H. Gupta et al., Tables of Partitions. Royal Society Mathematical Tables, Vol. 4, Cambridge Univ. Press, 1958, p. 122.", "N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"Vaclav Kotesovec, <a href=\"/A000714/b000714.txt\">Table of n, a(n) for n = 0..2000</a>", "Tomislav Došlić, <a href=\"https://cs.uwaterloo.ca/journals/JIS/VOL17/Doslic/doslic3.html\">Kepler-Bouwkamp Radius of Combinatorial Sequences</a>, Journal of Integer Sequences, Vol. 17, 2014, #14.11.3.", "Sanjaye Ramgoolam and Michał Studziński, <a href=\"https://arxiv.org/abs/2509.04234\">Simple harmonic oscillators from non-semisimple walled Brauer algebras</a>, arXiv:2509.04234 [hep-th], 2025. See pp. 5, 50.", "N. J. A. Sloane, <a href=\"/transforms.txt\">Transforms</a>"},
 "Formulae" -> {"EULER transform of 3, 3, 2, 2, 2, 2, 2, 2, ...", "G.f.: 1/((1-x)*(1-x^2)*Product_{k>=1} (1 - x^k)^2). - _Emeric Deutsch_, Apr 17 2006", "a(n) ~ 3^(1/4) * exp(2*Pi*sqrt(n/3)) / (8 * Pi^2 * n^(1/4)). - _Vaclav Kotesovec_, Aug 18 2015"},
 "Examples" -> {"a(2)=9 because we have 2, 2', 2\", 1+1, 1'+1', 1\"+1\", 1+1', 1+1\", 1'+1\"."},
 "CrossReferences" -> {},
 "Keywords" -> {"nonn"},
 "Offset" -> {0, 2},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"Extended with formula from _Christian G. Bower_, Apr 15 1998"},
 "MathematicaCode" -> {"p=Product[1/(1-x^i),{i,1,20}];CoefficientList[Series[p^2/(1 - x)/(1 - x^2), {x, 0, 20}], x] (* _Geoffrey Critzer_, Nov 28 2011 *)"},
 "MapleCode" -> {"g:=1/((1-x)*(1-x^2)*product((1-x^k)^2,k=1..40)): gser:=series(g,x=0,50): seq(coeff(gser,x,n),n=0..32); # _Emeric Deutsch_, Apr 17 2006"},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {},
 "PureFunction" -> Function[n, SeriesCoefficient[1/((1 - x)*(1 - x^2)*Product[(1 - x^k)^2, {k, 1, n}]), {x, 0, n}]],
 "LLMComment" -> "Counts partitions of n with three kinds of 1 and 2 and two kinds of 3,4,5,...; computed via series coefficient of the generating function 1/((1-x)(1-x^2)*Product[(1-x^k)^2, k>=1]).",
 "SequenceClassification" -> "Combinatorial",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 33
|>]
|>