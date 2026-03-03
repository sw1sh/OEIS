<|"ID" -> "A000921", "Sequence" -> {7, 31, 43, 67, 73, 79, 103, 127, 163, 
   181, 223, 229, 271, 277, 307, 313, 337, 349, 409, 421, 439, 457, 463, 499, 
   523, 577, 643, 661, 673, 691, 709, 727, 757, 769, 811, 823, 829, 853, 877, 
   919, 967, 991, 997, 1021, 1069, 1087, 1093, 1117, 1123, 1171, 1213}, 
 "Name" -> "Primes p of the form 3k+1 such that Sum_{x=1..p} cos(2*Pi*x^3/p) \
> sqrt(p).", "Comments" -> {"For the first 1000 terms in this sequence \
(primes up to 44683), the minimum difference between sqrt(p) and the sum is \
1.47633.... Hence there does not seem to be a need to compute the sum to high \
precision. - _T. D. Noe_, Jun 20 2012"}, 
 "References" -> {"H. Hasse, Vorlesungen \[UDoubleDot]ber Zahlentheorie. \
Springer-Verlag, NY, 1964, p. 482.", 
   "G. B. Mathews, Theory of Numbers, 2nd edition. Chelsea, NY, p. 228.", "N. \
J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes \
this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of \
Integer Sequences, Academic Press, 1995 (includes this sequence)."}, 
 "Links" -> {"T. D. Noe, <a href=\"/A000921/b000921.txt\">Table of n, a(n) \
for n = 1..1000</a>", "D. R. Heath-Brown, <a \
href=\"https://ora.ox.ac.uk/objects/uuid:16c3966e-61cb-499d-839c-559b3794fcff\
\">Kummer's Conjecture for Cubic Gauss Sums</a>.", "J. von Neumann and H. H. \
Goldstine, <a href=\"https://doi.org/10.1090/S0025-5718-1953-0055784-0\">A \
numerical study of a conjecture of Kummer</a>, Math. Comp., 7 (1953), \
133-134.", "J. von Neumann and H. H. Goldstine, <a \
href=\"/A000921/a000921.pdf\">A numerical study of a conjecture of \
Kummer</a>, Math. Comp., 7 (1953), 133-134. [Annotated scanned copy]"}, 
 "Formulae" -> {}, "Examples" -> 
  {"7 is here because the sum of cos(2*Pi*x^3/7) = 4.7409 > sqrt(7)."}, 
 "CrossReferences" -> {"Cf. A000922, A000923, A002476."}, 
 "Keywords" -> {"nonn"}, "Offset" -> {1, 1}, "Author" -> "_N. J. A. Sloane_", 
 "Extensions" -> {"Edited by _Don Reble_, May 26 2007"}, 
 "MathematicaCode" -> {"isok[p_] :=Mod[p, 3]==1 && PrimeQ[p] && \
Sum[Cos[2*Pi*x^3/p], {x, 1, p}] > Sqrt[p]; Select[Range[1213], isok] (* \
_James C. McMahon_, Dec 10 2023 *)"}, "MapleCode" -> {}, 
 "OtherCode" -> <|"PARI" -> {"isok(p) = isprime(p) && ((p % 3) == 1) && \
(sum(x=1, p, cos(2*Pi*x^3/p)) > sqrt(p)); \\\\ _Michel Marcus_, Oct 16 2017"}\
|>, "FormerIDs" -> {"M4398", "N1854", "#50", "Jan", "15", "2026", 
   "09:37:40"}, "CrossReferenceIDs" -> {"A000922", "A000923", "A002476"}|>
