<|
 "ID" -> "A000685",
 "FormerIDs" -> {"M3995", "N1656"},
 "Revision" -> 42,
 "LastModified" -> "May 10 2025 23:14:28",
 "Sequence" -> {1, 5, 41, 545, 11681, 402305, 22207361, 1961396225, 276825510401, 62368881977345, 22413909724518401, 12840603873823473665, 11720394922432296755201, 17037597932370037286600705},
 "Name" -> "Number of 3-colored labeled graphs on n nodes, divided by 3.",
 "Comments" -> {"Sequence represents 1/3 of the number of 3-colored labeled graphs on n nodes. Indeed, on p. 413 of the Read paper, column 3 is 3, 15, 123, 1635, ...; or see A047863. - _Emeric Deutsch_, May 06 2004"},
 "References" -> {"R. C. Read, personal communication.", "N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"T. D. Noe, <a href=\"/A000685/b000685.txt\">Table of n, a(n) for n = 1..50</a>", "S. R. Finch, <a href=\"http://www.people.fas.harvard.edu/~sfinch/\">Bipartite, k-colorable and k-colored graphs</a> (3*A000685)", "S. R. Finch, <a href=\"/A191371/a191371.pdf\">Bipartite, k-colorable and k-colored graphs</a>, June 5, 2003. [Cached copy, with permission of the author]", "R. C. Read, <a href=\"http://cms.math.ca/10.4153/CJM-1960-035-0\">The number of k-colored graphs on labelled nodes</a>, Canad. J. Math., 12 (1960), 410-414.", "R. C. Read, <a href=\"/A000684/a000684_1.pdf\">Letter to N. J. A. Sloane, Oct. 29, 1976</a>", "R. P. Stanley, <a href=\"http://www-math.mit.edu/~rstan/pubs/pubfiles/18.pdf\">Acyclic orientation of graphs</a> Discrete Math. 5 (1973), 171-178. North Holland Publishing Company.", "Eric Weisstein's World of Mathematics, <a href=\"https://mathworld.wolfram.com/k-ColorableGraph.html\">k-Colorable Graph</a>"},
 "Formulae" -> {"a(n) = (1/3)Sum_{j=0..n} binomial(n, j)*2^(j(n-j))*c(j) where c(n) = Sum_{i=0..n} binomial(n, i)*2^(i(n-i)) = A047863(n). - _Emeric Deutsch_, May 06 2004", "From _Peter Bala_, Apr 12 2013: (Start)", "a(n) = 1/3*A191371(n). Let E(x) = Sum_{n >= 0} x^n/(n!*2^C(n,2)). Then a generating function for this sequence is 1/3*E(x)^3 - 1/3 = Sum_{n >= 1} a(n)*x^n/(n!*2^C(n,2)) = x + 5*x^2/(2!*2) + 41*x^3/(3!*2^3) + .... In general, E(x)^k, k = 1, 2, ..., is a generating function for labeled k-colored graphs (see Read). For examples see A047863 (k = 2), A191371 (k = 3) and A223887 (k = 4). (End)"},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A000683, A047863, A191371, A223887."},
 "Keywords" -> {"nonn", "easy", "nice"},
 "Offset" -> {1, 2},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"More terms from Pab Ter (pabrlos(AT)yahoo.com) and _Emeric Deutsch_, May 05 2004"},
 "MathematicaCode" -> {"a[n_] := 1/3*Sum[ 2^((i-j)*j + i*(n-i))*Binomial[n, i]*Binomial[i, j], {i, 0, n}, {j, 0, i}]; Table[ a[n], {n, 1, 14}] (* _Jean-François Alcover_, Dec 07 2011, after _Emeric Deutsch_ *)"},
 "MapleCode" -> {"c[0]:=1: for n from 1 to 30 do c[n]:=sum(binomial(n,i)*2^(i*(n-i)),i=0..n) od: a:=n->(1/3)*sum(binomial(n,j)*2^(j*(n-j))*c[j],j=0..n): seq(a(n),n=1..19);"},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {"A000683", "A047863", "A191371", "A223887"},
 "PureFunction" -> Function[n, (1/3)*Sum[2^((i - j)*j + i*(n - i))*Binomial[n, i]*Binomial[i, j], {i, 0, n}, {j, 0, i}]],
 "LLMComment" -> "Counts one-third of the number of 3-colored labeled graphs on n nodes, computed via a double sum over binomial coefficients weighted by powers of 2.",
 "SequenceClassification" -> "Combinatorial",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 14
|>]
|>