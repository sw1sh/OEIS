<|"ID" -> "A000712", "Sequence" -> {1, 2, 5, 10, 20, 36, 65, 110, 185, 300, 
   481, 752, 1165, 1770, 2665, 3956, 5822, 8470, 12230, 17490, 24842, 35002, 
   49010, 68150, 94235, 129512, 177087, 240840, 326015, 439190, 589128, 
   786814, 1046705, 1386930, 1831065, 2408658, 3157789, 4126070, 5374390}, 
 "Name" -> "a(n) = number of partitions of n into parts of 2 kinds.", 
 "Comments" -> {"For n >= 1, a(n) is also the number of conjugacy classes in \
the automorphism group of the n-dimensional hypercube. This automorphism \
group is the wreath product of the cyclic group C_2 and the symmetric group \
S_n, its order is in sequence A000165. - Dan Fux (dan.fux(AT)OpenGaia.com or \
danfux(AT)OpenGaia.com), Nov 04 2001", "Also, number of noncongruent matrices \
in GL_n(Z): each Jordan block can only have +1 or -1 on the diagonal. - \
Michele Dondi (blazar(AT)lcm.mi.infn.it), Jun 15 2004", "a(n) = Sum \
(k(1)+1)*(k(2)+1)*...*(k(n)+1), where the sum is taken over all \
(k(1),k(2),...,k(n)) such that k(1)+2*k(2)+...+n*k(n) = n, k(i)>=0, i=1..n, \
cf. A104510, A077285. - _Vladeta Jovovic_, Apr 21 2005", "Convolution of \
partition numbers (A000041) with itself. - _Graeme McRae_, Jun 07 2006", "Num\
ber of one-to-one partial endofunctions on n unlabeled points. Connected \
components are either cycles or \"lines\", hence two for each size. - \
_Franklin T. Adams-Watters_, Dec 28 2006", "Equals A000716: (1, 3, 9, 22, \
561, 108, ...) convolved with A010815. A000716 = the number of partitions of \
n into parts of 3 kinds = the Euler transform of [3,3,3,...]. - _Gary W. \
Adamson_, Oct 26 2008", "Paraphrasing the g.f.: 1 + 2x + 5x^2 + ... = s(x) * \
s(x^2) * s(x^3) * s(x^4) * ...; where s(x) = 1 + 2x + 3x^2 + 4x^3 + ... is \
(up to a factor x) the g.f. of A000027. - _Gary W. Adamson_, Apr 01 2010", "A\
lso equals number of partitions of 2n in which the odd parts appear as many \
times in even as in odd positions. - _Wouter Meeussen_, Apr 17 2013", "Also \
number of ordered pairs (R,S) with R a partition of r, S a partition of s, \
and r+s=n; see example.  This corresponds to the formula a(n) = sum(r+s==n, \
p(r)*p(s) ) = Sum_{k=0..n} p(k)*p(n-k). - _Joerg Arndt_, Apr 29 2013", "Also \
the number of all multi-graphs with exactly n-edges and with vertex degrees 1 \
or 2. - _Ebrahim Ghorbani_, Dec 02 2013", "If one decomposes k-permutations \
into cycles and so-called paths, the number of different type of \
decompositions equals to a(k); see the paper by Chen, Ghorbani, and Wong. - \
_Ebrahim Ghorbani_, Dec 02 2013", "Let T(n,k) be the number of partitions of \
n having parts 1 through k of two kinds, with T(n,0) = A000041(n), the number \
of partitions of n. Then a(n) = T(n,0) + T(n-1,1) + T(n-2,2) + T(n-3,3) + ... \
- _Gregory L. Simay_, May 18 2019", "Also the number of orbits of projections \
in the partition monoid P_n under conjugation by permutations. - _James \
East_, Jul 21 2020", "Also the number of partitions of 2n whose Ferrers \
diagrams are domino-tileable (follows from formulas given in the comments to \
A304710). - _Jonas Karlsson_, Dec 09 2025"}, 
 "References" -> {"H. Gupta et al., Tables of Partitions. Royal Society \
Mathematical Tables, Vol. 4, Cambridge Univ. Press, 1958, p. 90.", 
   "J. Riordan, Combinatorial Identities, Wiley, 1968, p. 199.", "N. J. A. \
Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this \
sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer \
Sequences, Academic Press, 1995 (includes this sequence).", "R. P. Stanley, \
Enumerative Combinatorics, Cambridge, Vol. 1, 1999; see Proposition 2.5.2 on \
page 78."}, "Links" -> {"Seiichi Manyama, <a \
href=\"/A000712/b000712.txt\">Table of n, a(n) for n = 0..10000</a> (first \
501 terms from T. D. Noe)", "Arvind Ayyer, Amritanshu Prasad, and Steven \
Spallone, <a href=\"https://arxiv.org/abs/1812.00608\">Macdonald trees and \
determinants of representations for finite Coxeter groups</a>, \
arXiv:1812.00608 [math.RT], 2018.", "Michael Baake, <a \
href=\"http://dx.doi.org/10.1063/1.526087\">Structure and representations of \
the hyperoctahedral group</a>, J. Math. Phys. 25 (1984) 3171, table 1.", "Rol\
and Bacher and P. De La Harpe, <a \
href=\"https://hal.archives-ouvertes.fr/hal-01285685/document\">Conjugacy \
growth series of some infinitely generated groups</a>, hal-01285685v2, 2016."\
, "Jan Brandts and A Cihangir, <a \
href=\"https://arxiv.org/abs/1512.03044\">Enumeration and investigation of \
acute 0/1-simplices modulo the action of the hyperoctahedral group</a>, arXiv \
preprint arXiv:1512.03044 [math.CO], 2015.", "E. Rodney Canfield, Carla D. \
Savage, and Herbert S. Wilf, <a \
href=\"https://arxiv.org/abs/math/0308061\">Regularly spaced subsums of \
integer partitions</a>, arXiv:math/0308061 [math.CO], 2003.", "Alexandre \
Chaduteau, Nyan Raess, Henry Davenport, and Frank Schindler, <a \
href=\"https://arxiv.org/abs/2409.10359\">Hilbert Space Fragmentation in the \
Chiral Luttinger Liquid</a>, arXiv:2409.10359 [cond-mat.str-el], 2024. See \
pp. 8, 11.", "Alexandre Chaduteau, Nyan Raess, Henry Davenport, and Frank \
Schindler, <a \
href=\"https://doi.org/10.1103/PhysRevB.111.165105\">Momentum-space modulated \
symmetries in the Luttinger liquid</a>, Phys. Rev. B (2025) Vol. 111, Art. \
No. 165105. See p. 9.", "B. F. Chen, E. Ghorbani, and K. B. Wong, <a \
href=\"https://doi.org/10.37236/3711\">Cyclic decomposition of k-permutations \
and eigenvalues of the arrangement graphs</a>, Electronic J. Combin. 20(4) \
(2013), #P22.", "William Y. C. Chen, Kathy Q. Ji, and Herbert S. Wilf, <a \
href=\"https://arxiv.org/abs/math/0605474\">BG-ranks and 2-cores</a>, \
arXiv:math/0605474 [math.CO], 2006.", "William Y. C. Chen, Daniel K. Du, \
Qing-Hu Hou, and Lisa H. Sun, <a \
href=\"https://arxiv.org/abs/1206.6642\">Congruences of Multipartition \
Functions Modulo Powers of Primes</a>, arXiv:1206.6642v1 [math.CO], 2012.", "\
W. Edwin Clark, Mohamed Elhamdadi, Xiang-dong Hou, Masahico Saito and Timothy \
Yeatman, <a href=\"https://arxiv.org/abs/1107.5777\">Connected Quandles \
Associated with Pointed Abelian Groups</a>, arXiv preprint arXiv:1107.5777 \
[math.RA], 2011.", "W. Edwin Clark and Xiang-dong Hou, <a \
href=\"https://arxiv.org/abs/1108.2215\">Galkin Quandles, Pointed Abelian \
Groups, and Sequence A000712</a> arXiv:1108.2215 [math.CO], Aug 10, 2011. \
[added by Jonathan Vos Post]", "Shouvik Datta, M. R. Gaberdiel, W. Li, and C. \
Peng, <a href=\"https://arxiv.org/abs/1606.07070\">Twisted sectors from plane \
partitions</a>, arXiv preprint arXiv:1606.07070 [hep-th], 2016. See Sect. \
2.1.", "Mario De Salvo, Dario Fasino, Domenico Freni, and Giovanni Lo Faro, \
<a href=\"http://dx.doi.org/10.1016/j.jalgebra.2014.05.033\">Fully simple \
semihypergroups, transitive digraphs, and sequence A000712</a>, Journal of \
Algebra, Volume 415, 1 October 2014, pp. 65-87.", "Mario De Salvo, Dario \
Fasino, Domenico Freni, and Giovanni Lo Faro, <a \
href=\"https://doi.org/10.2298/FIL1812177S\">Semihypergroups Obtained by \
Merging of 0-semigroups with Groups</a>, Filomat (2018) Vol. 32, No. 12, \
4177-4194.", "Sela Fried, <a href=\"/A000712/a000712.pdf\">Evaluations of \
several series in the base e^Pi</a>, 2025.", "Summer Haag, Praneel Samanta, \
Swati, Holly Swisher, Stephanie Treneer, and Robin Visser, <a \
href=\"https://arxiv.org/abs/2601.18138\">Repellent properties of perfect \
powers on partition functions: a heuristic approach</a>, arXiv:2601.18138 \
[math.NT], 2026. See p. 26, Fig. 5C.", "Paul Hammond and Richard Lewis, <a \
href=\"https://doi.org/10.1155/S0161171204311439\">Congruences in ordered \
pairs of partitions</a>, Int. J. Math. Math. Sci. (2004), no.45--48, \
2509--2512.", "Ruth Hoffmann, \[CapitalODoubleDot]zg\[UDoubleDot]r \
Akg\[UDoubleDot]n, and Christopher Jefferson, <a \
href=\"https://arxiv.org/abs/2311.17581\">Composable Constraint Models for \
Permutation Enumeration</a>, arXiv:2311.17581 [cs.DM], 2023.", "Saud Hussein, \
<a href=\"https://arxiv.org/abs/1806.05416\">An Identity for the Partition \
Function Involving Parts of k Different Magnitudes</a>, arXiv:1806.05416 \
[math.NT], 2018.", "INRIA Algorithms Project, <a \
href=\"http://ecs.inria.fr/services/structure?nbr=129\">Encyclopedia of \
Combinatorial Structures 129</a>.", "Han Mao Kiah, Anshoo Tandon, and Mehul \
Motani, <a href=\"https://arxiv.org/abs/1901.00387\">Generalized \
Sphere-Packing Bound for Subblock-Constrained Codes</a>, arXiv:1901.00387 \
[cs.IT], 2019.", "Vaclav Kotesovec, <a \
href=\"https://arxiv.org/abs/1509.08708\">A method of finding the asymptotics \
of q-series based on the convolution of generating functions</a>, \
arXiv:1509.08708 [math.CO], Sep 30 2015, p. 8.", "Yen-chi R. Lin and Shu-Yen \
Pan, <a href=\"https://arxiv.org/abs/2406.14851\">A recursive relation for \
bipartition numbers</a>, arXiv:2406.14851 [math.CO], 2024.", "Pierre Nataf, \
Mikl\[OAcute]s Lajk\[OAcute], Alexander Wietek, Karlo Penc, \
Fr\[EAcute]d\[EAcute]ric Mila, and Andreas M. L\[ADoubleDot]uchli, <a \
href=\"https://arxiv.org/abs/1601.00958\">Chiral spin liquids in triangular \
lattice SU(N) fermionic Mott insulators with artificial gauge fields</a>, \
arXiv:1601.00958 [cond-mat.quant-gas], 2016.", "Simon Plouffe, <a \
href=\"https://arxiv.org/abs/2509.15609\">Numbers in the base e^Pi</a>, \
arXiv:2509.15609 [math.NT], 2025. See p. 11/24, marked 8.", "Sylvain Prolhac, \
<a href=\"https://arxiv.org/abs/1404.1315\">Spectrum of the totally \
asymmetric simple exclusion process on a periodic lattice--first excited \
states</a>, arXiv preprint arXiv:1404.1315 [cond-mat.stat-mech], 2014.", 
   "N. J. A. Sloane, <a href=\"/transforms.txt\">Transforms</a>.", "Jacob \
Sprittulla, <a href=\"https://arxiv.org/abs/2008.09984\">On Colored \
Factorizations</a>, arXiv:2008.09984 [math.CO], 2020.", "<a \
href=\"/index/Pro#1mxtok\">Index entries for expansions of Product_{k >= 1} \
(1-x^k)^m</a>"}, "Formulae" -> {"G.f.: Product_{m>=1} 1/(1 - x^m)^2.", 
   "a(n) = Sum_{k=0..n} p(k)*p(n-k), where p(n) = A000041(n).", "Euler \
transform of period 1 sequence [ 2, 2, 2, ...]. - _Michael Somos_, Jul 22 \
2003", "a(n) = A006330(n) + A001523(n). - _Michael Somos_, Jul 22 2003", "a(0\
) = 1, a(n) = (1/n)*Sum_{k=0..n-1} 2*a(k)*sigma_1(n-k). - _Joerg Arndt_, Feb \
05 2011", "a(n) ~ (1/12)*3^(1/4)*n^(-5/4)*exp((2/3)*sqrt(3)*Pi*sqrt(n)). - \
Joe Keane (jgk(AT)jgk.org), Sep 13 2002", "G.f.: Product_{i>=1} (1 + \
x^i)^(2*A001511(i)) (see A000041). - _Jon Perry_, Jun 06 2004", "More precise \
asymptotics: a(n) ~ exp(2*Pi*sqrt(n/3)) / (4*3^(3/4)*n^(5/4)) * (1 - \
(Pi/(12*sqrt(3)) + 15*sqrt(3)/(16*Pi)) / sqrt(n) + (Pi^2/864 + 315/(512*Pi^2) \
+ 35/192)/n). - _Vaclav Kotesovec_, Jan 22 2017", 
   "From _Peter Bala_, Jan 26 2016: (Start)", 
   "a(n) is odd iff n = 2*m and p(m) is odd.", 
   "a(n) = (2/n)*Sum_{k = 0..n} k*p(k)*p(n-k) for n >= 1.", "Conjecture: : \
a(n) is divisible by 5 when n is congruent to 2, 3 or 4 modulo 5. (End)", 
   "Conjecture is proved in Hammond and Lewis. - _Yen-chi R. Lin_, Jun 24 \
2024", 
   "G.f.: exp(2*Sum_{k>=1} x^k/(k*(1 - x^k))). - _Ilya Gutkovskiy_, Feb 06 \
2018", "With the convention that a(n) = 0 for n < 0 we have the recurrence \
a(n) = g(n) + Sum_{k >= 1} (-1)^(k+1)*(2*k + 1)*a(n - k*(k + 1)/2), where \
g(n) = (-1)^m if n = m*(3*m - 1)/2 is a generalized pentagonal number \
(A001318) else g(n) = 0. For example, n = 7 = -2*(3*(-2) - 1)/2 is a \
pentagonal number, g(7) = 1, and so a(7) = 1 + 3*a(6) - 5*a(4) + 7*a(1) = 1 + \
195 - 100 + 14 = 110. - _Peter Bala_, Apr 06 2022", "a(n) = p(n/2) + Sum_{k \
\\in Z, k != 0} (-1)^{k-1} a(n-k^2), here p(n) = A000041(n) and p(x) = 0 when \
x is not an integer. - _Yen-chi R. Lin_, Jun 24 2024", "Conjecture: a(25*n + \
23) is divisible by 25 (checked for n < 400). [added Dec 26 2025: proved by \
Chen et al., 2016 - see equation 1.14] - _Peter Bala_, Jan 13 2025", "Empiric\
al: Sum_{n>=0} a(n) / exp(n*Pi) = exp(-Pi/12) * 2^(3/4) * Gamma(3/4)^2 / \
Pi^(1/2) = A388085. - _Simon Plouffe_, Sep 14 2025", "Plouffe's empirical \
observation is true (see Fried link). - _Sela Fried_, Dec 01 2025"}, 
 "Examples" -> {"Assume there are integers of two kinds: k and k'; then a(3) \
= 10 since 3 has the following partitions into parts of two kinds: 111, 111', \
11'1', 1'1'1', 12, 1'2, 12', 1'2', 3, and 3'. - _W. Edwin Clark_, Jun 24 \
2011", "There are a(4)=20 partitions of 4 into 2 sorts of parts. Here p:s \
stands for \"part p of sort s\":", "01:  [ 1:0  1:0  1:0  1:0  ]", 
   "02:  [ 1:0  1:0  1:0  1:1  ]", "03:  [ 1:0  1:0  1:1  1:1  ]", 
   "04:  [ 1:0  1:1  1:1  1:1  ]", "05:  [ 1:1  1:1  1:1  1:1  ]", 
   "06:  [ 2:0  1:0  1:0  ]", "07:  [ 2:0  1:0  1:1  ]", 
   "08:  [ 2:0  1:1  1:1  ]", "09:  [ 2:0  2:0  ]", "10:  [ 2:0  2:1  ]", 
   "11:  [ 2:1  1:0  1:0  ]", "12:  [ 2:1  1:0  1:1  ]", 
   "13:  [ 2:1  1:1  1:1  ]", "14:  [ 2:1  2:1  ]", "15:  [ 3:0  1:0  ]", 
   "16:  [ 3:0  1:1  ]", "17:  [ 3:1  1:0  ]", "18:  [ 3:1  1:1  ]", 
   "19:  [ 4:0  ]", "20:  [ 4:1  ]", "- _Joerg Arndt_, Apr 28 2013", 
   "The a(4)=20 ordered pairs (R,S) of partitions for n=4 are", "([4], [])", 
   "([3, 1], [])", "([2, 2], [])", "([2, 1, 1], [])", "([1, 1, 1, 1], [])", 
   "([3], [1])", "([2, 1], [1])", "([1, 1, 1], [1])", "([2], [2])", 
   "([2], [1, 1])", "([1, 1], [2])", "([1, 1], [1, 1])", "([1], [3])", 
   "([1], [2, 1])", "([1], [1, 1, 1])", "([], [4])", "([], [3, 1])", 
   "([], [2, 2])", "([], [2, 1, 1])", "([], [1, 1, 1, 1])", 
   "This list was created with the SageMath command", 
   "for P in PartitionTuples(2,4) : print P;", 
   "- _Joerg Arndt_, Apr 29 2013", "G.f. = 1 + 2*x + 5*x^2 + 10*x^3 + 20*x^4 \
+ 36*x^5 + 65*x^6 + 110*x^7 + 185*x^8 + ..."}, 
 "CrossReferences" -> {"Cf. A000165, A000041, A002107 (reciprocal of g.f.).", 
   "Cf. A002720.", "Cf. A000716, A010815. - _Gary W. Adamson_, Oct 26 2008", 
   "Row sums of A175012. - _Gary W. Adamson_, Apr 03 2010", 
   "Column k=2 of A144064.", 
   "Cf. A008619, A000070, A000990, A285217, A304045, A304710."}, 
 "Keywords" -> {"nonn", "easy", "nice", "changed"}, "Offset" -> {0, 2}, 
 "Author" -> "_N. J. A. Sloane_", "Extensions" -> 
  {"More terms from Joe Keane (jgk(AT)jgk.org), Nov 17 2001", 
   "More terms from Michele Dondi (blazar(AT)lcm.mi.infn.it), Jun 15 2004", 
   "Definition rewritten by _N. J. A. Sloane_, Apr 02 2022", 
   "Name simplified by _Sean A. Irvine_, Feb 24 2026"}, 
 "MathematicaCode" -> {"CoefficientList[ Series[ Product[1/(1 - x^n)^2, {n, \
40}], {x, 0, 37}], x]; (* _Robert G. Wilson v_, Feb 03 2005 *)", "Table[Count\
[Partitions[2*n], q_ /; Tr[(-1)^Mod[Flatten[Position[q, _?OddQ]], 2]] === 0], \
{n, 12}] (* _Wouter Meeussen_, Apr 17 2013 *)", "a[ n_] := SeriesCoefficient[ \
QPochhammer[ x]^-2, {x, 0, n}]; (* _Michael Somos_, Oct 12 2015 *)", "Table[L\
ength@IntegerPartitions[n, All, Range@n~Join~Range@n], {n, 0, 15}] (* _Robert \
Price_, Jun 15 2020 *)"}, "MapleCode" -> {"with(combinat): A000712:= n-> \
add(numbpart(k)*numbpart(n-k), k=0..n): seq(A000712(n), n=0..40); # _Emeric \
Deutsch_"}, "OtherCode" -> <|"PARI" -> {"{a(n) = my(A); if( n<0, 0, A = x * \
O(x^n); polcoeff( 1 / eta(x + A)^2, n))}; /* _Michael Somos_, Nov 14 2002 */"\
, "Vec(1/eta('x+O('x^66))^2) /* _Joerg Arndt_, Jun 25 2011 */"}, 
   "Haskell" -> {"a000712 = p a008619_list where\np _          0 = 1\np \
ks'@(k:ks) m = if m < k then 0 else p ks' (m - k) + p ks m\n-- _Reinhard \
Zumkeller_, Nov 06 2012"}, "Julia" -> {"# DedekindEta is defined in \
A000594.\nA000712List(len) = DedekindEta(len, -2)\nA000712List(39) |> println \
# _Peter Luschny_, Mar 09 2018"}, "SageMath" -> {"# uses[EulerTransform from \
A166861]\na = BinaryRecurrenceSequence(0, 1, 2, 2)\nb = \
EulerTransform(a)\nprint([b(n) for n in range(40)]) # _Peter Luschny_, Nov 11 \
2020"}, "Python" -> {"from sympy import npartitions\ndef A000712(n): return \
(sum(npartitions(k)*npartitions(n-k) for k in range(n+1>>1))<<1) + (0 if n&1 \
else npartitions(n>>1)**2) # _Chai Wah Wu_, Sep 25 2023"}|>, 
 "FormerIDs" -> {"M1376", "N0536", "#333", "Feb", "24", "2026", "16:07:24"}, 
 "CrossReferenceIDs" -> {"A000041", "A000070", "A000165", "A000716", 
   "A000990", "A002107", "A002720", "A008619", "A010815", "A144064", 
   "A175012", "A285217", "A304045", "A304710"}|>
