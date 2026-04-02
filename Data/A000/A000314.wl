<|
 "ID" -> "A000314",
 "FormerIDs" -> {"M3639", "N1480"},
 "Revision" -> 31,
 "LastModified" -> "Nov 05 2025 15:35:22",
 "Sequence" -> {1, 1, 1, 4, 31, 362, 5676, 111982, 2666392, 74433564, 2384579440, 86248530296, 3476794472064, 154579941792256, 7514932528712896, 396595845237540600, 22581060079942183936, 1379771773100463174608, 90059660791562688208128, 6253914166368448348512064},
 "Name" -> "Number of mixed Husimi trees with n nodes; or labeled polygonal cacti with bridges.",
 "Comments" -> {},
 "References" -> {"N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"Alois P. Heinz, <a href=\"/A000314/b000314.txt\">Table of n, a(n) for n = 0..100</a>", "G. W. Ford and G. E. Uhlenbeck, <a href=\"https://www.jstor.org/stable/89494\">Combinatorial problems in the theory of graphs III</a>, Proc. Nat. Acad. Sci. USA, 42 (1956), 529-535.", "<a href=\"/index/Ca#cacti\">Index entries for sequences related to cacti</a>", "<a href=\"/index/Tra#trees\">Index entries for sequences related to trees</a>"},
 "Formulae" -> {"a(n) = A035351/n, n>0. - _Christian G. Bower_, Nov 15 1998"},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A000083, A000237, A035082, A035349-A035357."},
 "Keywords" -> {"nonn"},
 "Offset" -> {0, 4},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"More terms from _Christian G. Bower_, Nov 15 1998"},
 "MathematicaCode" -> {"A[n_] := A[n] = If[n <= 0, x, Normal[Series[x*Exp[(2*A[n-1]-A[n-1]^2)/ (2-2*A[n-1])], {x, 0, n+2}]]]; a[n_] := If[n == 0, 1, Coefficient [Series[A[n-1], {x, 0, n+1}], x, n]*(n-1)!]; Table [a[n], {n, 0, 30}] (* _Jean-François Alcover_, Mar 03 2014, after _Alois P. Heinz_ *)"},
 "MapleCode" -> {"A:= proc(n) option remember; if n<=0 then x else convert(series(x* exp((2*A(n-1) -A(n-1)^2)/ (2-2*A(n-1))),x=0,n+2), polynom) fi end: a:= n-> if n=0 then 1 else coeff(series(A(n-1), x=0,n+1), x,n)*(n-1)! fi: seq(a(n), n=0..30); # _Alois P. Heinz_, Aug 20 2008"},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {"A000083", "A000237", "A035082", "A035349", "A035357"},
 "LLMComment" -> "Number of mixed Husimi trees with n nodes; translated directly from the provided Mathematica recursion for A[n] and a[n].",
 "SequenceClassification" -> "Combinatorial",
 "PureFunction" -> Function[n, If[n == 0, 1, Coefficient[Series[Nest[Function[p, Normal[Series[x*Exp[(2*p - p^2)/(2 - 2*p)], {x, 0, n + 2}]]], x, n - 1], {x, 0, n + 1}], x, n]*(n - 1)!]]
|>