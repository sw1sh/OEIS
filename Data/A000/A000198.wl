<|
 "ID" -> "A000198",
 "Sequence" -> {1, 1, 3, 3, 5, 9, 21, 21, 81, 81, 81, 243, 243, 441, 1215, 1701, 1701, 6561, 6561, 6561, 45927, 45927, 45927, 137781, 137781, 229635, 1594323, 1594323, 1594323, 4782969, 4782969, 7971615, 14348907, 33480783, 33480783, 129140163, 129140163, 129140163},
 "Name" -> "Largest order of automorphism group of a tournament with n nodes.",
 "Comments" -> {},
 "References" -> {"J. W. Moon, Topics on Tournaments. Holt, NY, 1968, p. 81.", "N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"Joseph Myers, <a href=\"/A000198/b000198.txt\">Table of n, a(n) for n = 1..1000</a>", "B. Alspach, <a href=\"http://dx.doi.org/10.4153/CMB-1968-078-3\">A combinatorial proof of a conjecture of Goldberg and Moon</a>, Canad. Math. Bull. 11 (1968), 655-661.", "B. Alspach, <a href=\"https://doi.org/10.4153/CMB-1970-061-7\">On point-symmetric tournaments</a>, Canad. Math. Bull., 13 (1970), 317-323. [<a href=\"/A002086/a002086.pdf\">Annotated copy</a>] See g(n) as defined on page 317 (NOT on page 322).", "B. Alspach and J. L. Berggren, <a href=\"http://dx.doi.org/10.4153/CMB-1973-003-7\">On the determination of the maximum order of the group of a tournament</a>, Canad. Math. Bull 16 (1973), 11-14.", "J. D. Dixon, <a href=\"http://dx.doi.org/10.4153/CMB-1967-048-9\">The maximum order of the group of a tournament</a>, Canad. Math. Bull. 10 (1967), 503-505.", "<a href=\"/index/To#tournament\">Index entries for sequences related to tournaments</a>"},
 "Formulae" -> {"a(3^k) = 3^((3^k - 1)/2), a(5*3^k) = 5*3^((5*3^k - 5)/2), a(7*3^k) = 7*3^((7*3^k - 5)/2), and, for all other n, a(n) = max(a(i)a(n-i)) where the maximum is taken over 1 <= i <= n-1 (from Alspach and Berggren (1973) Theorem 4).", "a(3r) = (3^r)a(r), a(n) = a(n-1) for n = 1, 2 or 4 mod 9, a(9k+8) = max(a(9k+7), a(5)a(9k+3)), a(9k+5) = max(a(2)a(9k+3), a(5)a(9k), a(7)a(9k-2)), a(9k+7) = a(7)a(9k) (from Alspach and Berggren (1973) Theorem 5)."},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A000568, A374164."},
 "Keywords" -> {"nonn", "nice"},
 "Offset" -> {1, 3},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"Edited and extended by _Joseph Myers_, Jun 28 2012"},
 "MathematicaCode" -> {"a[n_] := a[n] = With[{t = Mod[n, 9]}, Which[ IntegerQ[Log[3, n]], 3^((1/2)*(n-1)),{q, r} = QuotientRemainder[n, 5]; r == 0 && IntegerQ[Log[3, q]], 5*3^((1/2)*(n-5)),{q, r} = QuotientRemainder[n, 7];r == 0 && IntegerQ[Log[3, q]], 7*3^((1/2)*(n-5)), {q, r} = QuotientRemainder[n, 3]; r == 0, 3^q*a[q],MemberQ[{1, 2, 4}, t], a[n-1],t == 8, Max[a[n-1], a[5]*a[n-5]], t == 5, Max[a[2]*a[n-2],a[5]*a[n-5], a[7]*a[n-7]],True, a[7]*a[n-7]]]; Table[a[n], {n, 1, 38}] (* _Jean-François Alcover_, Nov 12 2012, after _Alois P. Heinz_ *)"},
 "MapleCode" -> {"a:= proc(n) local t, r; t:= irem(n, 9);", "`if`(3^ilog[3](n)=n, 3^((3^ilog[3](n)-1)/2),", "`if`(irem(n, 5, 'r')=0 and 3^ilog[3](r)=r, 5*3^((5*3^ilog[3](r)-5)/2),", "`if`(irem(n, 7, 'r')=0 and 3^ilog[3](r)=r, 7*3^((7*3^ilog[3](r)-5)/2),", "`if`(irem(n, 3, 'r')=0, 3^r*a(r),", "`if`(t in {1, 2, 4}, a(n-1),", "`if`(t = 8, max(a(n-1), a(5)*a(n-5)),", "`if`(t = 5, max(a(2)*a(n-2), a(5)*a(n-5), a(7)*a(n-7)),", "a(7)*a(n-7) )))))))", "end:", "seq(a(n), n=1..50);  # _Alois P. Heinz_, Jun 29 2012"},
 "OtherCode" -> <|
 "Python" -> {"from functools import lru_cache\n@lru_cache(maxsize=None)\ndef A000198(n):\nif n <= 7: return (1, 1, 3, 3, 5, 9, 21)[n-1]\nif (r:=n%9) in {0,3,6}:\nreturn 3**(m:=n//3)*A000198(m)\nelif r in {1,2,4}:\nreturn A000198(n-1)\nelif r == 5:\nreturn max(A000198(n-2),5*A000198(n-5),21*A000198(n-7))\nelif r == 7:\nreturn 21*A000198(n-7)\nelif r == 8:\nreturn max(A000198(n-1),5*A000198(n-5)) # _Chai Wah Wu_, Jul 01 2024"}
|>,
 "FormerIDs" -> {"M2280", "N0902", "#59", "Jul", "01", "2024", "14:55:37"},
 "CrossReferenceIDs" -> {"A000568", "A374164"},
 "PureFunction" -> Missing["ParseFailed"],
 "LLMComment" -> "Computes the largest order of the automorphism group of a tournament on n nodes using a recursive formula based on divisibility by 3, 5, 7 and residues mod 9, following Alspach and Berggren (1973).",
 "SequenceClassification" -> "Combinatorial"
|>