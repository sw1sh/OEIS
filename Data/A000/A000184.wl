<|
 "ID" -> "A000184",
 "FormerIDs" -> {"M2128", "N0843"},
 "Revision" -> 51,
 "LastModified" -> "Jan 19 2025 00:34:43",
 "Sequence" -> {2, 22, 164, 1030, 5868, 31388, 160648, 795846, 3845020, 18211380, 84876152, 390331292, 1775032504, 7995075960, 35715205136, 158401506118, 698102372988, 3059470021316, 13341467466520, 57918065919924, 250419305769512, 1078769490401032, 4631680461623664, 19825379450255900, 84622558822506328, 360270317908904328, 1530148541536781488, 6484511936352543096, 27423786092731382000, 115756362341775227888},
 "Name" -> "Number of genus 0 rooted maps with 3 faces with n vertices.",
 "Comments" -> {},
 "References" -> {"N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence).", "T. R. S. Walsh, Combinatorial Enumeration of Non-Planar Maps. Ph.D. Dissertation, Univ. of Toronto, 1971."},
 "Links" -> {"Alois P. Heinz, <a href=\"/A000184/b000184.txt\">Table of n, a(n) for n = 2..500</a>", "Richard P. Stanley, <a href=\"http://www-math.mit.edu/~rstan/ec/catadd.pdf\">CATALAN ADDENDUM</a>, version of Jul 19, 2008, p. 24. [From _Jonathan Vos Post_, Aug 16 2008]", "M. S. Tokmachev, <a href=\"https://vestnik.susu.ru/mmph/article/viewFile/8337/6806\">Correlations Between Elements and Sequences in a Numerical Prism</a>, Bulletin of the South Ural State University, Ser. Mathematics. Mechanics. Physics, 2019, Vol. 11, No. 1, 24-33.", "W. T. Tutte, <a href=\"http://dx.doi.org/10.1090/S0002-9904-1968-11877-4\">On the enumeration of planar maps</a>, Bull. Amer. Math. Soc. 74 1968 64-74.", "T. R. S. Walsh and A. B. Lehman, <a href=\"http://dx.doi.org/10.1016/0095-8956(72)90056-1\">Counting rooted maps by genus</a>, J. Comb. Thy B13 (1972), 122-141 and 192-218.", "<a href=\"/A007401/a007401_1.pdf\">Notes</a>"},
 "Formulae" -> {"a(n) = 2 * A029887(n-2). - _Ralf Stephan_, Aug 17 2004", "a(n) = 4^n*Gamma(n+3/2)/(3*sqrt(Pi)*Gamma(n)) - n*4^(n-1). - _Mark van Hoeij_, Jul 06 2010", "From _G. C. Greubel_, Jul 18 2024: (Start)", "a(n) = (n/12)*( (n+1)*(n+2)*Catalan(n+1) - 3*4^n ).", "G.f.: x*(1 - sqrt(1 - 4*x))/(1-4*x)^(5/2).", "E.g.f.: (x/3)*exp(2*x)*( - 3*exp(2*x) + 3*(1+2*x)*BesselI(0, 2*x) + (3+8*x)*BesselI(1, 2*x) + 2*x*BesselI(2, 2*x) ). (End)"},
 "Examples" -> {},
 "CrossReferences" -> {"Column 3 of A269920.", "Column 0 of A270407.", "Cf. A000108, A029887."},
 "Keywords" -> {"nonn"},
 "Offset" -> {2, 1},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"More terms from _Sean A. Irvine_, Nov 14 2010"},
 "MathematicaCode" -> {"a[n_] := 1/12*(2^(n+1)*(2*n+1)!!/(n-1)!-3*4^n*n); Table[a[n], {n, 2, 31}] (* _Jean-François Alcover_, Mar 12 2014 *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 "Magma" -> {"[n*((n+1)*(n+2)*Catalan(n+1) - 3*4^n)/12: n in [2..30]]; // _G. C. Greubel_, Jul 18 2024"},
 "SageMath" -> {"[n*(2*(2*n+1)*binomial(2*n,n) - 3*4^n)//12 for n in range(2,30)] # _G. C. Greubel_, Jul 18 2024"}
|>,
 "CrossReferenceIDs" -> {"A000108", "A029887", "A269920", "A270407"},
 "PureFunction" -> Function[n, 4^n*(Gamma[n + 3/2]/(3*Sqrt[Pi]*Gamma[n])) - n*4^(n - 1)],
 "LLMComment" -> "Counts genus 0 rooted maps with 3 faces and n vertices using a closed form involving Gamma functions derived by van Hoeij.",
 "SequenceClassification" -> "Combinatorial",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 30
|>]
|>