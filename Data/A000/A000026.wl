<|
 "ID" -> "A000026",
 "Sequence" -> {1, 2, 3, 4, 5, 6, 7, 6, 6, 10, 11, 12, 13, 14, 15, 8, 17, 12, 19, 20, 21, 22, 23, 18, 10, 26, 9, 28, 29, 30, 31, 10, 33, 34, 35, 24, 37, 38, 39, 30, 41, 42, 43, 44, 30, 46, 47, 24, 14, 20, 51, 52, 53, 18, 55, 42, 57, 58, 59, 60, 61, 62, 42, 12, 65, 66, 67, 68, 69, 70, 71, 36},
 "Name" -> "Mosaic numbers or multiplicative projection of n: if n = Product (p_j^k_j) then a(n) = Product (p_j * k_j).",
 "Comments" -> {"a(n) = n if n is squarefree.", "a(2n) = 2n if and only if n is squarefree. - _Peter Munn_, Feb 05 2017"},
 "References" -> {"N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"T. D. Noe, <a href=\"/A000026/b000026.txt\">Table of n, a(n) for n = 1..10000</a>", "R. A. Gillman, <a href=\"https://www.jstor.org/stable/2324471\">The Average Size of a Certain Arithmetic Function, A6660 solution</a>, Amer. Math. Monthly, 100 (1993), pp. 296-298.", "B. Gordon and M. M. Robertson, <a href=\"http://dx.doi.org/10.4153/CJM-1965-094-9\">Two theorems on mosaics</a>, Canad. J. Math., 17 (1965), 1010-1014.", "A. A. Mullin, <a href=\"http://dx.doi.org/10.1090/S0002-9904-1963-10961-1\">Some related number-theoretic functions</a>, Research Problem 4, Bull. Amer. Math. Soc., 69 (1963), 446-447.", "Daniel Tsai, <a href=\"http://math.colgate.edu/~integers/v32/v32.mail.html\">A recurring pattern in natural numbers of a certain property</a>, Integers (2021) Vol. 21, Article #A32."},
 "Formulae" -> {"n = Product (p_j^k_j) -> a(n) = Product (p_j * k_j).", "Multiplicative with a(p^e) = p*e. - _David W. Wilson_, Aug 01 2001", "a(n) = A005361(n) * A007947(n). - _Enrique Pérez Herrero_, Jun 24 2010", "a(A193551(n)) = n and a(m) != n for m < A193551(n). - _Reinhard Zumkeller_, Aug 27 2011", "Sum_{k=1..n} a(k) ~ c * n^2, where c = (zeta(2)^2/2) * Product_{p prime} (1 - 3/p^2 + 2/p^3 + 1/p^4 - 1/p^5) = 0.4175724194... . - _Amiram Eldar_, Oct 25 2022"},
 "Examples" -> {"24 = 2^3*3^1, a(24) = 2*3*3*1 = 18."},
 "CrossReferences" -> {"Cf. A005117, A005361, A007947, A008474, A013661, A193551."},
 "Keywords" -> {"nonn", "easy", "nice", "mult"},
 "Offset" -> {1, 2},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"Example, program, definition, comments and more terms added by _Olivier Gérard_ (02/99)."},
 "MathematicaCode" -> {"Array[ Times@@Flatten[ FactorInteger[ # ] ]&, 100 ]"},
 "MapleCode" -> {"A000026 := proc(n) local e,j; e := ifactors(n)[2]:", "mul(e[j][1]*e[j][2], j=1..nops(e)) end:", "seq(A000026(n), n=1..80); # _Peter Luschny_, Jan 17 2011"},
 "OtherCode" -> <|
 "PARI" -> {"a(n)=local(f); if(n<1,0,f=factor(n); prod(k=1,matsize(f)[1],f[k,1]*f[k,2]))", "a(n)=my(f=factor(n)); factorback(f[,1])*factorback(f[,2]) \\\\ _Charles R Greathouse IV_, Apr 04 2016"},
 "Haskell" -> {"a000026 n = f a000040_list n 1 (0^(n-1)) 1 where\nf _  1 q e y  = y * e * q\nf ps'@(p:ps) x q e y\n| m == 0    = f ps' x' p (e+1) y\n| e > 0     = f ps x q 0 (y * e * q)\n| x < p * p = f ps' 1 x 1 y\n| otherwise = f ps x 1 0 y\nwhere (x', m) = divMod x p\na000026_list = map a000026 [1..]\n-- _Reinhard Zumkeller_, Aug 27 2011"},
 "Python" -> {"from math import prod\nfrom sympy import factorint\ndef a(n): f = factorint(n); return prod(p*f[p] for p in f)\nprint([a(n) for n in range(1, 73)]) # _Michael S. Branicky_, May 27 2021"}
|>,
 "FormerIDs" -> {"M0467", "N0171", "#69", "Nov", "05", "2025", "15:35:21"},
 "CrossReferenceIDs" -> {"A005117", "A005361", "A007947", "A008474", "A013661", "A193551"},
 "FormattedWLCode" -> {"{1, 2, 3, 4, 5, 6, 7, 6, 6, 10, 11, 12, 13, 14, 15, 8, 17, 12, 19, 20, 21, 22, 23, 18, 10, 26, 9, 28, 29, 30, 31, 10, 33, 34, 35, 24, 37, 38, 39, 30, 41, 42, 43, 44, 30, 46, 47, 24, 14, 20, 51, 52, 53, 18, 55, 42, 57, 58, 59, 60, 61, 62, 42, 12, 65, 66, 67, 68, 69, 70, 71, 36, 73, 74, 30, 76, 77, 78, 79, 40, 12, 82, 83, 84, 85, 86, 87, 66, 89, 60, 91, 92, 93, 94, 95, 30, 97, 28, 66, 40}"},
 "PureFunction" -> Missing["NotAvailable"],
 "LLMComment" -> "Mosaic/multiplicative projection. Requires factorization-based construction."
|>