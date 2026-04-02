<|
 "ID" -> "A000590",
 "FormerIDs" -> {"M4908", "N2104"},
 "Revision" -> 50,
 "LastModified" -> "Nov 05 2025 15:35:22",
 "Sequence" -> {1, 13, 104, 663, 3705, 19019, 92092, 427570, 1924065, 8454225, 36463440, 154969620, 650872404, 2707475148, 11173706960, 45812198536, 186803188858, 758201178306, 3065415516592, 12352414499425, 49634247352235, 198954083924505, 795816335698020, 3177498557750790},
 "Name" -> "a(n) = 13*binomial(2n,n-6)/(n+7).",
 "Comments" -> {"Number of lattice paths from (0,0) to (n,n) with steps E=(1,0) and N=(0,1) which touch but do not cross the line x-y=6. - _Herbert Kociemba_, May 24 2004", "Number of standard tableaux of shape (n+6,n-6). - _Emeric Deutsch_, May 30 2004"},
 "References" -> {"N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"T. D. Noe, <a href=\"/A000590/b000590.txt\">Table of n, a(n) for n = 6..200</a>", "Richard K. Guy, <a href=\"http://www.cs.uwaterloo.ca/journals/JIS/VOL3/GUY/catwalks.html\">Catwalks, Sandsteps and Pascal Pyramids</a>, J. Integer Seqs., Vol. 3 (2000), Article 00.1.6.", "Athanasios Papoulis, <a href=\"https://www.jstor.org/stable/43636019\">A new method of inversion of the Laplace transform</a>, Quart. Applied Math. 14 (1956), 405ff.", "Athanasios Papoulis, <a href=\"/A000108/a000108_8.pdf\">A new method of inversion of the Laplace transform</a>, Quart. Appl. Math 14 (1957), 405-414. [Annotated scan of selected pages]", "John Riordan, <a href=\"https://doi.org/10.1090/S0025-5718-1975-0366686-9\">The distribution of crossings of chords joining pairs of 2n points on a circle</a>, Math. Comp., 29 (1975), 215-222."},
 "Formulae" -> {"G.f.: x^6*C(x)^13, where C(x)=[1-sqrt(1-4x)]/(2x) is g.f. for the Catalan numbers (A000108). - _Emeric Deutsch_, May 30 2004", "Let A be the Toeplitz matrix of order n defined by: A[i,i-1]=-1, A[i,j]=Catalan(j-i), (i<=j), and A[i,j]=0, otherwise. Then, for n>=12, a(n-6)=(-1)^(n-12)*coeff(charpoly(A,x),x^12). - _Milan Janjic_, Jul 08 2010", "a(n) = A214292(2*n-1,n-7) for n > 6. - _Reinhard Zumkeller_, Jul 12 2012", "-(n+7)*(n-6)*a(n) + 2*n*(2*n-1)*a(n-1) = 0. - _R. J. Mathar_, Jun 20 2013", "From _Amiram Eldar_, Sep 26 2022: (Start)", "Sum_{n>=6} 1/a(n) = 16777/5460 - 128*Pi/(117*sqrt(3)).", "Sum_{n>=6} (-1)^n/a(n) = 787536*log(phi)/(325*sqrt(5)) - 14210999/27300, where phi is the golden ratio (A001622). (End)", "a(n) ~ 13 * 4^n / (n^(3/2) * sqrt(Pi)). - _Amiram Eldar_, Oct 10 2025"},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A000108, A001622, A214292."},
 "Keywords" -> {"nonn", "easy"},
 "Offset" -> {6, 2},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {},
 "MathematicaCode" -> {"a[n_] := 13*Binomial[2*n, n-6]/(n+7); Array[a, 24, 6] (* _Amiram Eldar_, Sep 26 2022 *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 "PARI" -> {"a(n) = 13*binomial(2*n,n-6)/(n+7); \\\\ _Michel Marcus_, Oct 16 2017"}
|>,
 "CrossReferenceIDs" -> {"A000108", "A001622", "A214292"},
 "PureFunction" -> Function[n, 13*(Binomial[2*n, n - 6]/(n + 7))],
 "LLMComment" -> "Computes a(n) = 13*Binomial[2n, n-6]/(n+7), a Catalan-related ballot number sequence, using the direct closed-form binomial formula.",
 "SequenceClassification" -> "Combinatorial",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 24
|>]
|>