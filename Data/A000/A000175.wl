<|
 "ID" -> "A000175",
 "FormerIDs" -> {"M2000", "N0790"},
 "Revision" -> 29,
 "LastModified" -> "Aug 23 2016 04:09:31",
 "Sequence" -> {1, 1, 2, 11, 38, 946, 4580, 202738, 3786092, 261868876, 1992367192, 2381255244240, 21411255538848, 2902625722978656, 451716954504285504, 319933105641374465472, 3761845343198709705600},
 "Name" -> "Related to zeros of Bessel function.",
 "Comments" -> {"Constant term of the Rayleigh polynomials. [From Herman Jamke (hermanjamke(AT)fastmail.fm), Aug 20 2010]"},
 "References" -> {"N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"H. Jamke, <a href=\"/A000175/b000175.txt\">Table of n, a(n) for n=1..100</a>. [From Herman Jamke (hermanjamke(AT)fastmail.fm), Sep 03 2010]", "M. Delest, J.M. Fedou, <a href=\"http://www.mathe2.uni-bayreuth.de/axel/papers/fedou:enumeration_of_skew_ferrers_diagrams.ps.gz\">Enumeration of skew Ferrers diagrams</a>, preprint LaBRI nA degs 89, Bordeaux, Juin 1989 [From Herman Jamke (hermanjamke(AT)fastmail.fm), Sep 03 2010]", "N. Kishore, <a href=\"http://www.ams.org/jams/2009-22-02/S0894-0347-08-00618-8/S0894-0347-08-00618-8.pdf\">The Rayleigh Polynomial</a>, Proc. Amer. Math. Soc. 15, No. 6 (1964), pp. 911-917. [From Herman Jamke (hermanjamke(AT)fastmail.fm), Aug 20 2010]", "D. H. Lehmer, <a href=\"http://dx.doi.org/10.1090/S0025-5718-45-99084-3\">Zeros of the Bessel function J_{nu}(x)</a>, Math. Comp. 1 (1945), 405-407.", "D. H. Lehmer, <a href=\"/A000175/a000175.pdf\">Zeros of the Bessel function J_{nu}(x)</a>, Math. Comp., 1 (1943-1945), 405-407. [Annotated scanned copy]", "<a href=\"/index/Be#Bessel\">Index entries for sequences related to Bessel functions or polynomials</a>"},
 "Formulae" -> {},
 "Examples" -> {},
 "CrossReferences" -> {},
 "Keywords" -> {"nonn"},
 "Offset" -> {1, 3},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"More terms from Herman Jamke (hermanjamke(AT)fastmail.fm), Aug 20 2010"},
 "MathematicaCode" -> {"pi0[n_] := Product[k^Floor[n/k], {k, 1, n}]; J[v_, m_] := Sum[(-1)^n*(x/2)^( 2*n + v)/(n!*(n+v)!), {n, 0, m}] + O[x]^(2*m+v); p = J[1, 101]/(2*J[0, 101]); Reap[For[n=1, n <= 40, n += 2, Print[\"a(\", (n+1)/2, \") = \", an = SeriesCoefficient[p, n]*pi0[(n+1)/2]*2^(n+1)]; Sow[an]]][[2, 1]] (* _Jean-François Alcover_, Feb 04 2016, adapted from Herman Jamke's 2nd PARI script *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 "PARI" -> {"alpha(k,n)=if(k<floor(n/2),2,if(n%2==1,2,1))\ne(r,k,n)=floor(n/r)-floor(k/r)-floor((n-k)/r)\nphi2(n)=if(n<3,return(1),return(sum(k=1,floor(n/2),alpha(k,n)*phi2(k)*phi2(n-k)*prod(r=1,n-1,(v+r)^e(r,k,n)))))\nfor(m=1,30,print1(polcoeff(phi2(m),0)\",\")) \\\\ Herman Jamke (hermanjamke(AT)fastmail.fm), Aug 20 2010", "pi0(n)=prod(k=1,n,k^floor(n/k))\nJ(v,m)=sum(n=0,m,(-1)^n*(x/2)^(2*n+v)/(n!*(n+v)!))+O(x^(2*m+v))\np=J(1,101)/(2*J(0,101));forstep(n=1,200,2,print((n+1)/2\" \"polcoeff(p,n)*pi0((n+1)/2)*2^(n+1))) \\\\ Herman Jamke (hermanjamke(AT)fastmail.fm), Sep 03 2010"}
|>,
 "CrossReferenceIDs" -> {},
 "LLMComment" -> "Constant term of the Rayleigh polynomials; translated from the Mathematica code using truncated Bessel-series ratio.",
 "SequenceClassification" -> "Analytic",
 "PureFunction" -> Function[n, Module[{m = 2*n - 1, x, pi0, j, p}, pi0[t_] := Product[k^Floor[t/k], {k, 1, t}]; j[v_, mm_] := Sum[(-1)^k*((x/2)^(2*k + v)/(k!*(k + v)!)), {k, 0, mm}]; p = Normal[Series[j[1, m]/(2*j[0, m]), {x, 0, m}]]; SeriesCoefficient[p, {x, 0, m}]*pi0[n]*2^(m + 1)]]
|>