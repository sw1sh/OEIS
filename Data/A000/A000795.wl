<|"ID" -> "A000795", "Sequence" -> {1, 2, 12, 152, 3472, 126752, 6781632, 
   500231552, 48656756992, 6034272215552, 929327412759552, 
   174008703107274752, 38928735228629389312, 10255194381004799025152, 
   3142142941901073853366272, 1107912434323301224813002752, 
   445427836895850552387642130432}, "Name" -> "Sali\[EAcute] numbers: \
expansion of cosh x / cos x = Sum_{n >= 0} a(n)*x^(2n)/(2n)!.", 
 "Comments" -> {"Named after the German mathematician Hans Sali\[EAcute] \
(1902-1978). - _Amiram Eldar_, Jun 10 2021"}, 
 "References" -> 
  {"Louis Comtet, Advanced Combinatorics, Reidel, 1974, p. 86, Problem 32.", 
   "Hans Sali\[EAcute], Arithmetische Eigenschaften der Koeffizienten einer \
speziellen Hurwitzschen Potenzreihe, Wiss. Z. Karl-Marx-Univ. Leipzig \
Math.-Natur. Reihe 12 (1963), pp. 617-618.", "N. J. A. Sloane, A Handbook of \
Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. \
Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic \
Press, 1995 (includes this sequence)."}, 
 "Links" -> {"T. D. Noe, <a href=\"/A000795/b000795.txt\">Table of n, a(n) \
for n = 0..100</a>", "Peter Bala, <a href=\"/A000795/a000795.pdf\">A triangle \
for calculating A000795</a>, 2017.", "L. Carlitz, <a \
href=\"https://doi.org/10.1007/BF01298317\">The coefficients of cosh x/ cos \
x</a>, Monatshefte f\[UDoubleDot]r Mathematik, Vol. 69, No. 2 (1965), pp. \
129-135.", "Timothy Chow and Richard Stanley, <a \
href=\"http://mathoverflow.net/questions/113983/sali%C3%A9-permutations-and-f\
air-permutations\">Sali\[EAcute] permutations and fair permutations</a>, \
MathOverflow, 2012.", "Marc Del\[EAcute]glise and Jean-Louis Nicolas, <a \
href=\"https://cs.uwaterloo.ca/journals/JIS/VOL18/Deleglise/deleglise3.html\"\
>On the Largest Product of Primes with Bounded Sum</a>, Journal of Integer \
Sequences, Vol. 18 (2015), Article 15.2.8.", "J. M. Gandhi, <a \
href=\"https://www.jstor.org/stable/3029194\">The coefficients of cosh x/ cos \
x and a note on Carlitz's coefficients of sinh x / sin x</a>, Math. Magazine, \
Vol. 31, No. 4 (1958), pp. 185-191..", "J. M. Gandhi and V. S. Taneja, <a \
href=\"https://www.fq.math.ca/Scanned/10-4/gandhi.pdf\">The coefficients of \
cosh x / cos x</a>, Fib. Quart., Vol. 10, No. 4 (1972), pp. 349-353.", "M. S. \
Krick, <a href=\"https://www.jstor.org/stable/2687850\">On the coefficients \
of cosh x / cos x</a>, Math. Mag., Vol. 34, No. 1 (1960), pp. 37-40.", "Peter \
Luschny, <a \
href=\"https://oeis.org/wiki/User:Peter_Luschny/SeidelTransform\">An old \
operation on sequences: the Seidel transform</a>."}, 
 "Formulae" -> {"a(n) = Sum_{k=0..n} binomial(2n, 2k)*A000364(n-k). - \
_Philippe Del\[EAcute]ham_, Dec 16 2003", "a(n) = Sum_{k>=0} \
(-1)^(n+k)*2^(2n-k)*A065547(n, k). - _Philippe Del\[EAcute]ham_, Feb 26 2004"\
, 
   "a(n) = Sum_{k>=0} A086646(n, k). - _Philippe Del\[EAcute]ham_, Feb 26 2004"\
, "G.f.: 1 / (1 - (1^2+1)*x / (1 - 2^2*x / (1 - (3^2+1)*x / (1 - 4^2*x / (1 - \
(5^2+1)*x / (1 - 6^2*x / ...)))))). - _Michael Somos_, May 12 2012", "G.f.: \
Q(0)/(1-2*x), where Q(k) = 1 - 8*x^2*(2*k^2+2*k+1)*(k+1)^2/( \
8*x^2*(2*k^2+2*k+1)*(k+1)^2 - (1 - 8*x*k^2 - 4*x*k -2*x)*(1 - 8*x*k^2 - \
20*x*k -14*x)/Q(k+1) ); (continued fraction). - _Sergei N. Gladkovskii_, Oct \
22 2013", "a(n) ~ (2*n)! * 2^(2*n+2) * cosh(Pi/2) / Pi^(2*n+1). - _Vaclav \
Kotesovec_, Mar 08 2014", "a(n) = 1 - Sum_{k=1..n} (-1)^k * binomial(2*n,2*k) \
* a(n-k). - _Ilya Gutkovskiy_, Mar 09 2022"}, 
 "Examples" -> {"cosh x / cos x = Sum_{n>=0} a(n)*x^(2n)/(2n)! = 1 + x^2 + \
(1/2)*x^4 + (19/90)*x^6 + (31/360)*x^8 + (3961/113400)*x^10 + ...", "G.f. = 1 \
+ 2*x + 12*x^2 + 252*x^3 + 3472*x^4 + 126752*x^5 + 6781632*x^6 + ..."}, 
 "CrossReferences" -> {"A005647(n) = a(n)/2^n.", "Cf. A000364, A086646."}, 
 "Keywords" -> {"nonn", "easy", "nice"}, "Offset" -> {0, 2}, 
 "Author" -> "_N. J. A. Sloane_", "Extensions" -> {}, 
 "MathematicaCode" -> {"max = 16; se = Series[ Cosh[x] / Cos[x], {x, 0, \
2*max} ]; a[n_] := SeriesCoefficient[ se, 2*n ]*(2*n)!; Table[ a[n], {n, 0, \
max} ] (* _Jean-Fran\[CCedilla]ois Alcover_, Apr 02 2012 *)", "With[{nn=40},T\
ake[CoefficientList[Series[Cosh[x]/Cos[x],{x,0,nn}],x] Range[ \
0,nn]!,{1,-1,2}]] (* _Harvey P. Dale_, May 11 2012 *)", "a[ n_] := If[ n < 0, \
0, With[ {m = 2 n}, m! SeriesCoefficient[ Cosh[ x] / Cos[ x], {x, 0, m}]]]; \
(* _Michael Somos_, Aug 15 2015 *)"}, 
 "MapleCode" -> {"A000795 := proc(n)", 
   "(2*n)!*coeftayl( cosh(x)/cos(x),x=0,2*n) ;", 
   "end proc: # _R. J. Mathar_, Oct 20 2011"}, 
 "OtherCode" -> <|"SageMath" -> {"# Generalized algorithm of L. Seidel \
(1877)\ndef A000795_list(n) :\nR = []; A = {-1:0, 0:0}\nk = 0; e = 1\nfor i \
in range(n) :\nAm = 1 if e == 1 else 0\nA[k + e] = 0\ne = -e\nfor j in (0..i) \
:\nAm += A[k]\nA[k] = Am\nk += e\nif e == -1 : R.append(A[-i//2])\nreturn \
R\nA000795_list(10) # _Peter Luschny_, Jun 02 2012"}|>, 
 "FormerIDs" -> {"M2044", "N0810", "#90", "Nov", "26", "2025", "15:59:31"}, 
 "CrossReferenceIDs" -> {"A000364", "A005647", "A086646"}|>
