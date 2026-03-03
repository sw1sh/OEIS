<|"ID" -> "A000994", "Sequence" -> {1, 0, 1, 1, 2, 5, 13, 36, 109, 359, 1266, 
   4731, 18657, 77464, 337681, 1540381, 7330418, 36301105, 186688845, 
   995293580, 5491595645, 31310124067, 184199228226, 1116717966103, 
   6968515690273, 44710457783760, 294655920067105, 1992750830574681, 
   13817968813639426}, 
 "Name" -> "Shifts 2 places left under binomial transform.", 
 "Comments" -> {"a(n) is the number of permutations of [n-1] that avoid both \
of the dashed patterns 1-23 and 3-12 and start with a descent (or are a \
singleton). For example, a(5)=5 counts 2143, 3142, 3214, 3241, 4321. - _David \
Callan_, Nov 21 2011"}, "References" -> {"Ulrike Sattler, Decidable classes \
of formal power series with nice closure properties, Diplomarbeit im Fach \
Informatik, Univ. Erlangen - Nuernberg, Jul 27 1994", "N. J. A. Sloane, A \
Handbook of Integer Sequences, Academic Press, 1973 (includes this \
sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer \
Sequences, Academic Press, 1995 (includes this sequence)."}, 
 "Links" -> {"Alois P. Heinz, <a href=\"/A000994/b000994.txt\">Table of n, \
a(n) for n = 0..650</a> (first 101 terms from T. D. Noe)", "M. Bernstein and \
N. J. A. Sloane, <a href=\"https://arxiv.org/abs/math/0205301\">Some \
canonical sequences of integers</a>, Linear Alg. Applications, 226-228 \
(1995), 57-72; erratum 320 (2000), 210; arXiv:math/0205301 [math.CO], 2002.", 
   "M. Bernstein and N. J. A. Sloane, <a href=\"/A003633/a003633_1.pdf\">Some \
canonical sequences of integers</a>, Linear Alg. Applications, 226-228 \
(1995), 57-72; erratum 320 (2000), 210. [Link to Lin. Alg. Applic. version \
together with omitted figures]", "R. K. Guy, <a \
href=\"/A005347/a005347.pdf\">The Second Strong Law of Small Numbers</a>, \
Math. Mag, 63 (1990), no. 1, 3-20. [Annotated scanned copy]", 
   "N. J. A. Sloane, <a href=\"/transforms.txt\">Transforms</a>", "S. Tauber, \
<a href=\"https://www.jstor.org/stable/2308653\">On generalizations of the \
exponential function</a>, Amer. Math. Monthly, 67 (1960), 763-767."}, 
 "Formulae" -> {"Since this satisfies a recurrence similar to that of the \
Bell numbers (A000110), the asymptotic behavior is presumably just as \
complicated - see A000110 for details.", "However, a(n)/A000995(n) (e.g., \
77464/63117) -> 1.228..., the constant in A051148 and A051149.", "O.g.f.: \
A(x) = Sum_{n>=0} x^(2*n)*(1-n*x)/Product_{k=0..n} (1-k*x)^2. - _Paul D. \
Hanna_, Nov 02 2006", "Let S(n) = Sum_{k >= 1} k^n/k!^2. Then S(n) = \
a(n)*S(0) + A000995(n)*S(1) is stated in A086880, where S(0) = 2.279585302... \
(see A070910) and S(1) = 1.590636854... (see A096789). Cf. A088022. - _Peter \
Bala_, Jan 27 2015", "G.f. A(x) satisfies: A(x) = 1 + x^2 * A(x/(1 - x)) / (1 \
- x). - _Ilya Gutkovskiy_, Aug 09 2020"}, 
 "Examples" -> {"A(x) = 1 + x^2/(1-x) + x^4/((1-x)^2*(1-2x)) + \
x^6/((1-x)^2*(1-2x)^2*(1-3x)) +..."}, "CrossReferences" -> 
  {"Cf. A000995, A051139, A051140. Cf. A007318.", 
   "Column k=2 of A143983. Cf. A007476, A088022, A086880."}, 
 "Keywords" -> {"nonn", "easy", "nice", "eigen"}, "Offset" -> {0, 5}, 
 "Author" -> "_N. J. A. Sloane_", "Extensions" -> {}, 
 "MathematicaCode" -> {"a[n_] := a[n] = 1 + Sum[Binomial[n, k]*a[k-2], {k, 2, \
n}]; Join[{1, 0}, Table[a[n], {n, 0, 24}]] (* _Jean-Fran\[CCedilla]ois \
Alcover_, Oct 11 2011, after Maple *)"}, 
 "MapleCode" -> {"A000994 := proc(n) local k; option remember; if n <= 1 then \
1 else 1 + add(binomial(n, k)*A000994(k - 2), k = 2 .. n); fi; end;"}, 
 "OtherCode" -> <|"PARI" -> {"a(n)=polcoeff(sum(k=0, n, \
x^(2*k)*(1-k*x)/prod(j=0, k, 1-j*x+x*O(x^n))^2), n) \\\\ _Paul D. Hanna_, Nov \
02 2006"}, "Haskell" -> {"a000994 n = a000994_list !! n\na000994_list = 1 : 0 \
: us where\nus = 1 : 1 : f 2 where\nf x = (1 + sum (zipWith (*) (map \
(a007318' x) [2..x]) us)) : f (x + 1)\n-- _Reinhard Zumkeller_, Jun 02 2013"}\
|>, "FormerIDs" -> {"M1446", "N0572", "#62", "Nov", "05", "2025", 
   "15:35:23"}, "CrossReferenceIDs" -> {"A000995", "A007318", "A007476", 
   "A051139", "A051140", "A086880", "A088022", "A143983"}|>
