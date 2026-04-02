<|
 "ID" -> "A000589",
 "FormerIDs" -> {"M4797", "N2048"},
 "Revision" -> 61,
 "LastModified" -> "Nov 05 2025 15:35:22",
 "Sequence" -> {1, 11, 77, 440, 2244, 10659, 48279, 211508, 904475, 3798795, 15737865, 64512240, 262256280, 1059111900, 4254603804, 17018415216, 67837293986, 269638992062, 1069258071970, 4232010895376, 16723268860760, 65997186039785, 260170725132045, 1024713341952300},
 "Name" -> "a(n) = 11*binomial(2n,n-5)/(n+6).",
 "Comments" -> {"Number of lattice paths from (0,0) to (n,n) with steps E=(1,0) and N=(0,1) which touch but do not cross the line x-y=5. - _Herbert Kociemba_, May 24 2004", "Number of standard tableaux of shape (n+5,n-5). - _Emeric Deutsch_, May 30 2004"},
 "References" -> {"N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"T. D. Noe, <a href=\"/A000589/b000589.txt\">Table of n, a(n) for n = 5..200</a>", "Richard K. Guy, <a href=\"https://cs.uwaterloo.ca/journals/JIS/VOL3/GUY/catwalks.html\">Catwalks, sandsteps and Pascal pyramids</a>, J. Integer Sequences, Vol. 3 (2000), Article 00.1.6.", "Athanasios Papoulis, <a href=\"https://www.jstor.org/stable/43636019\">A new method of inversion of the Laplace transform</a>, Quart. Applied Math. 14 (1956), 405ff.", "Athanasios Papoulis, <a href=\"/A000108/a000108_8.pdf\">A new method of inversion of the Laplace transform</a>, Quart. Appl. Math 14 (1957), 405-414. [Annotated scan of selected pages]", "John Riordan, <a href=\"https://doi.org/10.1090/S0025-5718-1975-0366686-9\">The distribution of crossings of chords joining pairs of 2n points on a circle</a>, Math. Comp., 29 (1975), 215-222."},
 "Formulae" -> {"Expansion of x^5*C^11, where C = (1-(1-4*x)^(1/2))/(2*x) is the g.f. for the Catalan numbers, A000108. - _Philippe Deléham_, Feb 03 2004", "Let A be the Toeplitz matrix of order n defined by: A[i,i-1]=-1, A[i,j]=Catalan(j-i), (i<=j), and A[i,j]=0, otherwise. Then, for n>=10, a(n-5)=(-1)^(n-10)*coeff(charpoly(A,x),x^10). - _Milan Janjic_, Jul 08 2010", "a(n) = A214292(2*n-1,n-6) for n > 5. - _Reinhard Zumkeller_, Jul 12 2012", "-(n+6)*(n-5)*a(n) + 2*n*(2*n-1)*a(n-1) = 0. - _R. J. Mathar_, Jun 20 2013", "From _Amiram Eldar_, Sep 26 2022: (Start)", "Sum_{n>=5} 1/a(n) = 5993/1540 - 152*Pi/(99*sqrt(3)).", "Sum_{n>=5} (-1)^(n+1)/a(n) = 210624*log(phi)/(275*sqrt(5)) - 1262077/7700, where phi is the golden ratio (A001622). (End)", "a(n) ~ 11 * 4^n / (n^(3/2) * sqrt(Pi)). - _Amiram Eldar_, Oct 10 2025"},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A000108, A001622, A214292."},
 "Keywords" -> {"nonn", "easy"},
 "Offset" -> {5, 2},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {},
 "MathematicaCode" -> {"a[n_] := 11*Binomial[2*n, n-5]/(n+6); Array[a, 25, 5] (* _Amiram Eldar_, Sep 26 2022 *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {"A000108", "A001622", "A214292"},
 "PureFunction" -> Function[n, 11*(Binomial[2*n, n - 5]/(n + 6))],
 "LLMComment" -> "Computes a(n) = 11*Binomial(2n, n-5)/(n+6), a Catalan-related sequence (ballot numbers), directly using the closed-form formula.",
 "SequenceClassification" -> "Combinatorial",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 24
|>]
|>