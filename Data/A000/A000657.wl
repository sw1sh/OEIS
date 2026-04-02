<|
 "ID" -> "A000657",
 "FormerIDs" -> {},
 "Revision" -> 101,
 "LastModified" -> "Sep 24 2025 06:13:44",
 "Sequence" -> {1, 1, 4, 46, 1024, 36976, 1965664, 144361456, 13997185024, 1731678144256, 266182076161024, 49763143319190016, 11118629668610842624, 2925890822304510631936, 895658946905031792553984, 315558279782214450517374976, 126780706777739389745128013824},
 "Name" -> "Median Euler numbers (the middle numbers of Arnold's shuttle triangle).",
 "Comments" -> {"Also central terms of the triangle in A008280. - _Reinhard Zumkeller_, Nov 01 2013", "Conjecture: taking the sequence modulo an integer k gives an eventually purely periodic sequence with period dividing phi(k). For example, the sequence taken modulo 9 begins [1, 1, 4, 1, 7, 4, 1, 7, 4, 1, 7, ...] with an apparent period [4, 1, 7] of length 3 = phi(9)/2 beginning at a(2). - _Peter Bala_, May 08 2023"},
 "References" -> {"V. I. Arnold, Springer numbers and Morsification spaces. J. Algebraic Geom. 1 (1992), no. 2, 197-214."},
 "Links" -> {"Vincenzo Librandi, <a href=\"/A000657/b000657.txt\">Table of n, a(n) for n = 0..200</a>", "V. I. Arnold, <a href=\"https://doi.org/10.1070/RM1992v047n01ABEH000861\">The calculus of snakes and the combinatorics of Bernoulli, Euler and Springer numbers of Coxeter groups</a>, Uspekhi Mat. nauk., 47 (#1, 1992), 3-45 = Russian Math. Surveys, Vol. 47 (1992), 1-51.", "Ange Bigeni and Evgeny Feigin, <a href=\"https://arxiv.org/abs/1808.04275\">Symmetric Dellac configurations</a>, arXiv:1808.04275 [math.CO], 2018.", "D. Dumont, <a href=\"https://doi.org/10.1006/aama.1995.1014\">Further triangles of Seidel-Arnold type and continued fractions related to Euler and Springer numbers</a>, Adv. Appl. Math., 16 (1995), 275-296.", "Arthur Randrianarivony and Jiang Zeng, <a href=\"https://doi.org/10.1006/aama.1996.0001\">Une Famille de Polynomes Qui Interpole Plusieurs Suites Classiques de Nombres</a>, Adv. Appl. Math. 17 (1996), 1-26.", "L. Seidel, <a href=\"https://www.zobodat.at/pdf/Sitz-Ber-Akad-Muenchen-math-Kl_1877_0157-0187.pdf\">Über eine einfache Entstehungsweise der Bernoulli'schen Zahlen und einiger verwandten Reihen</a>, Sitzungsberichte der mathematisch-physikalischen Classe der königlich bayerischen Akademie der Wissenschaften zu München, vol. 7 (1877), 157-187."},
 "Formulae" -> {"Row sums of triangle, read by rows, [0, 1, 4, 9, 16, 25, 36, 49, ...] DELTA [1, 2, 6, 5, 11, 8, 16, 11, 21, 14, ...] where DELTA is Deléham's operator defined in A084938.", "G.f.: Sum_{n>=0} a(n)*x^n = 1/(1-1*1x/(1-1*3x/(1-2*5x/(1-2*7x/(1-3*9x/...))))). - _Ralf Stephan_, Sep 09 2004", "G.f.: 1/G(0) where G(k) = 1 - x*(8*k^2+4*k+1) - x^2*(k+1)^2*(4*k+1)*(4*k+3)/G(k+1); (recursively defined continued fraction). - _Sergei N. Gladkovskii_, Feb 05 2013", "G.f.: G(0)/(1-x), where G(k) = 1 - x^2*(k+1)^2*(4*k+1)*(4*k+3)/( x^2*(k+1)^2*(4*k+1)*(4*k+3) - (1 - x*(8*k^2+4*k+1))*(1 - x*(8*k^2+20*k+13))/G(k+1) ); (continued fraction). - _Sergei N. Gladkovskii_, Feb 01 2014", "a(n) = (-1)^(n)*Sum_{k=0..n} C(n,k)*Euler(n+k). - _Vladimir Kruchinin_, Apr 06 2015", "a(n) ~ 2^(4*n+5/2) * n^(2*n+1/2) / (exp(2*n) * Pi^(2*n+1/2)). - _Vaclav Kotesovec_, Apr 06 2015", "Conjectural e.g.f. as a continued fraction: 1/(1 - (1 - exp(-2*t))/(2 - (1 - exp(-4*t))/(1 - (1 - exp(-6*t))/(2 - (1 - exp(-8*t))/(1 - ... )))) = 1 + t + 4*t^2/2! + 46*t^3/3! + .... Cf. A005799. - _Peter Bala_, Dec 26 2019"},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A084938, A002832. For a signed version see A099023.", "Related polynomials in A098277.", "A diagonal of A323834.", "Cf. A005799."},
 "Keywords" -> {"nonn", "nice", "easy"},
 "Offset" -> {0, 3},
 "Author" -> "_N. J. A. Sloane_ and _Don Knuth_",
 "Extensions" -> {"More terms from Barbara Haas Margolius (margolius(AT)math.csuohio.edu), Feb 12 2001", "Corrected by _Sean A. Irvine_, Dec 22 2010"},
 "MathematicaCode" -> {"max = 20; rr[1, 1] = 1; For[i = 1, i <= 2*max - 1, i++, rr[i + 1, 1] = D[1 + Tan[x], {x, i}] /. x -> 0]; For[i = 2, i <= 2*max, i++, For[j = 2, j <= i, j++, rr[i, j] = rr[i, j - 1] - (-1)^i*rr[i - 1, j - 1]]]; Table[rr[2*i - 1, i], {i, 1, max}] (* _Jean-François Alcover_, Jul 10 2012, after Maple *)", "T[n_,0] := KroneckerDelta[n,0]; T[n_,k_] := T[n,k]=T[n,k-1]+T[n-1,n-k]; Table[T[2n,n], {n,0,16}] (* _Oliver Seipel_, Nov 24 2024, after _Peter Luschny_ *)"},
 "MapleCode" -> {"Digits := 40: rr := array(1..40,1..40): rr[1,1] := 1: for i from 1 to 39 do rr[i+1,1] := subs(x=0,diff(1+tan(x),x$i)): od: for i from 2 to 40 do for j from 2 to i do rr[i,j] := rr[i,j-1]-(-1)^i*rr[i-1,j-1]: od: od: [seq(rr[2*i-1,i],i=1..20)];", "# Alternatively after _Alois P. Heinz_ in A000111:", "b := proc(u, o) option remember;", "`if`(u + o = 0, 1, add(b(o - 1 + j, u - j), j = 1..u)) end:", "a := n -> b(n, n): seq(a(n), n = 0..15); # _Peter Luschny_, Oct 27 2017"},
 "OtherCode" -> <|
 "SageMath" -> {"# Algorithm of L. Seidel (1877)\ndef A000657_list(n) :\nR = []; A = {-1:0, 0:1}\nk = 0; e = 1\nfor i in (0..n) :\nAm = 0; A[k + e] = 0; e = -e\nfor j in (0..i) :\nAm += A[k]; A[k] = Am; k += e\nif e < 0 :\nR.append(A[0])\nreturn R\nA000657_list(30)  # _Peter Luschny_, Apr 02 2012"},
 "Haskell" -> {"a000657 n = a008280 (2 * n) n  -- _Reinhard Zumkeller_, Nov 01 2013"},
 "Maxima" -> {"a(n):=(-1)^(n)*sum(binomial(n,k)*euler(n+k),k,0,n); /* _Vladimir Kruchinin_, Apr 06 2015 */"}
|>,
 "CrossReferenceIDs" -> {"A002832", "A005799", "A084938", "A098277", "A099023", "A323834"},
 "PureFunction" -> Function[n, Module[{T}, T[m_, 0] := KroneckerDelta[m, 0]; T[m_, k_] := T[m, k] = T[m, k - 1] + T[m - 1, m - k]; T[2*n, n]]],
 "LLMComment" -> "Computes the median Euler numbers (middle of Arnold's shuttle triangle) as T[2n,n] where T[n,k] = T[n,k-1] + T[n-1,n-k] with T[n,0] = KroneckerDelta[n,0], using memoized recursion.",
 "SequenceClassification" -> "Combinatorial",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 17
|>]
|>