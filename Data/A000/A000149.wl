<|
 "ID" -> "A000149",
 "FormerIDs" -> {"M1751", "N0695"},
 "Revision" -> 65,
 "LastModified" -> "Aug 20 2025 16:19:02",
 "Sequence" -> {1, 2, 7, 20, 54, 148, 403, 1096, 2980, 8103, 22026, 59874, 162754, 442413, 1202604, 3269017, 8886110, 24154952, 65659969, 178482300, 485165195, 1318815734, 3584912846, 9744803446, 26489122129, 72004899337, 195729609428, 532048240601, 1446257064291},
 "Name" -> "a(n) = floor(e^n).",
 "Comments" -> {"A000079(n) <= a(n) <= A000244(n); for n > 0: A064780(n) = a(n+1) - a(n). - _Reinhard Zumkeller_, Mar 17 2015", "Satisfies Benford's law [Whyman et al., 2016]. - _N. J. A. Sloane_, Feb 12 2017"},
 "References" -> {"Federal Works Agency, Work Projects Administration for the City of NY, Tables of the Exponential Function. National Bureau of Standards, Washington, DC, 1939.", "A. Fletcher, J. C. P. Miller, L. Rosenhead and L. J. Comrie, An Index of Mathematical Tables. Vols. 1 and 2, 2nd ed., Blackwell, Oxford and Addison-Wesley, Reading, MA, 1962, Vol. 1, p. 230.", "N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"T. D. Noe, <a href=\"/A000149/b000149.txt\">Table of n, a(n) for n=0..300</a>", "R. K. Guy and N. J. A. Sloane, <a href=\"/A005180/a005180.pdf\">Correspondence</a>, 1988.", "Johan Kok, <a href=\"https://arxiv.org/abs/2507.16500\">Integer sequences with conjectured relation with certain graph parameters of the family of linear Jaco graphs</a>, arXiv:2507.16500 [math.CO], 2025. See p. 9.", "G. Whyman, N. Ohtori, E. Shulzinger and Ed. Bormashenko, <a href=\"https://doi.org/10.1016/j.physa.2016.06.054\">Revisiting the Benford law: When the Benford-like distribution of leading digits in sets of numerical data is expectable?</a>, Physica A: Statistical Mechanics and its Applications, 461 (2016), 595-601.", "<a href=\"/index/Be#Benford\">Index entries for sequences related to Benford's law</a>"},
 "Formulae" -> {"a(n)^(1/n) converges to e because |1-a(n)/e^n|=|e^n-a(n)|/e^n < e^(-n) and so a(n)^(1/n)=(e^n*(1+o(1)))^(1/n)=e*(1+o(1)). - _Hieronymus Fischer_, Jan 22 2006"},
 "Examples" -> {},
 "CrossReferences" -> {"Bisection: A116472.", "Cf. A001113, A003619, A000079, A000244, A064780 (first differences, apart from initial term).", "Cf. A000227 (round e^n), A001671 (ceiling e^n)."},
 "Keywords" -> {"nonn", "easy"},
 "Offset" -> {0, 2},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {},
 "MathematicaCode" -> {"a[n_]:=Floor[E^n]; (* _Vladimir Joseph Stephan Orlovsky_, Dec 12 2008 *)", "Floor[E^Range[0,30]] (* _Harvey P. Dale_, Apr 01 2012 *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 "PARI" -> {"a(n) = floor(exp(n)); \\\\ _Arkadiusz Wesolowski_, Nov 26 2011", "apply( A000149(n)=exp(n)\\1, [0..30]) \\\\ An error message will say so if default(realprecision) must be increased, for large n. - _M. F. Hasler_, May 27 2018"},
 "Haskell" -> {"a000149 = floor . (exp 1 ^)\na000149_list = let e = exp 1 in map floor $ iterate (* e) 1\n-- _Reinhard Zumkeller_, Mar 17 2015"},
 "Python" -> {"from sympy import floor, E\ndef a(n):  return floor(E**n)\nprint([a(n) for n in range(29)]) # _Michael S. Branicky_, Jul 20 2021"}
|>,
 "CrossReferenceIDs" -> {"A000079", "A000227", "A000244", "A001113", "A001671", "A003619", "A064780", "A116472"},
 "PureFunction" -> Function[n, Floor[E^n]],
 "LLMComment" -> "Computes floor(e^n) directly using Mathematica's built-in E constant and Floor function.",
 "SequenceClassification" -> "Analytic",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 29
|>]
|>