<|
 "ID" -> "A000658",
 "FormerIDs" -> {},
 "Revision" -> 34,
 "LastModified" -> "Feb 12 2026 18:45:10",
 "Sequence" -> {1, 4, 68, 1732, 51076, 1657904, 57793316, 2117525792, 80483121028, 3147565679824, 125937573689968, 5133632426499152, 212530848994367524, 8914634034287235856, 378138515326996979168, 16196097181014298854032, 699602751372555011868548, 30446552906718014390747536},
 "Name" -> "Strehl's sequence \"C_n^(3)\".",
 "Comments" -> {},
 "References" -> {"Volker Strehl, Binomial identities - combinatorial and algorithmic aspects. Trends in discrete mathematics. Discrete Math. 136 (1994), no. 1-3, 309-346."},
 "Links" -> {"Alois P. Heinz, <a href=\"/A000658/b000658.txt\">Table of n, a(n) for n = 0..595</a> (first 101 terms from Reinhard Zumkeller)", "Vaclav Kotesovec, <a href=\"/A000658/a000658.txt\">Recurrence (of order 6)</a>"},
 "Formulae" -> {"a(n) = Sum_{k=0..n} binomial(n, k)^2 * binomial(2k, k)^2 * binomial(2k, n-k).", "a(n) ~ 7^(2*n+5/2) / (20 * sqrt(15) * Pi^2 * n^2). - _Vaclav Kotesovec_, Mar 09 2014"},
 "Examples" -> {},
 "CrossReferences" -> {"Third row of array A094424.", "Cf. A007318."},
 "Keywords" -> {"nonn", "easy", "nice"},
 "Offset" -> {0, 2},
 "Author" -> "_Don Knuth_",
 "Extensions" -> {},
 "MathematicaCode" -> {"Table[Sum[Binomial[n,k]^2 Binomial[2k,k]^2 Binomial[2k,n-k],{k,0,n}], {n,0,25}] (* _Harvey P. Dale_, Oct 19 2011 *)"},
 "MapleCode" -> {"A000658:=n->add(binomial(n,k)^2*binomial(2*k,k)^2*binomial(2*k,n-k), k=0..n): seq(A000658(n), n=0..15); # _Wesley Ivan Hurt_, Sep 19 2014"},
 "OtherCode" -> <|
 "PARI" -> {"a(n)=sum(k=1,n, binomial(n, k)^2 * binomial(2*k, k)^2 * binomial(2*k, n-k)) \\\\ _Charles R Greathouse IV_, Sep 19 2014"},
 "Haskell" -> {"a000658 n = sum $ map c3 [0..n] where\nc3 k = (a007318' n k)^2 * (a007318' (2*k) k)^2 * a007318' (2*k) (n-k)\n-- _Reinhard Zumkeller_, May 20 2015"}
|>,
 "CrossReferenceIDs" -> {"A007318", "A094424"},
 "PureFunction" -> Function[n, Sum[Binomial[n, k]^2*Binomial[2*k, k]^2*Binomial[2*k, n - k], {k, 0, n}]],
 "LLMComment" -> "Strehl's sequence C_n^(3): sum over k of C(n,k)^2 * C(2k,k)^2 * C(2k,n-k), computed directly via the summation formula.",
 "SequenceClassification" -> "Combinatorial",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 18
|>]
|>