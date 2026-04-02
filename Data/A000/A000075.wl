<|
 "ID" -> "A000075",
 "FormerIDs" -> {"M1078", "N0408"},
 "Revision" -> 29,
 "LastModified" -> "Jan 13 2026 23:25:13",
 "Sequence" -> {0, 1, 2, 4, 7, 14, 23, 42, 76, 139, 258, 482, 907, 1717, 3269, 6257, 12020, 23171, 44762, 86683, 168233, 327053, 636837, 1241723, 2424228, 4738426, 9271299, 18157441, 35591647, 69820626, 137068908, 269270450, 529312241, 1041093048, 2048825748, 4034059456},
 "Name" -> "Number of positive integers <= 2^n of form 2*x^2 + 3*y^2.",
 "Comments" -> {},
 "References" -> {"N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"Daniel Shanks and Larry P. Schmid, <a href=\"https://doi.org/10.1090/S0025-5718-1966-0210678-1\">Variations on a theorem of Landau. Part I</a>, Math. Comp., 20 (1966), 551-569.", "<a href=\"/index/Qua#quadpop\">Index entries for sequences related to populations of quadratic forms</a>"},
 "Formulae" -> {},
 "Examples" -> {"a(3)=4 since 2^3=8 and 2=2*1^2, 3=3*1^2, 5=2*1^2+3*1^2, 8=2*2^2."},
 "CrossReferences" -> {"Cf. A002480."},
 "Keywords" -> {"nonn"},
 "Offset" -> {0, 3},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {},
 "MathematicaCode" -> {},
 "MapleCode" -> {},
 "OtherCode" -> <|
 "PARI" -> {"a(n)=if(n<0,0,sum(k=1,2^n,0<sum(y=0,sqrtint(k\\3),issquare((k-3*y^2)/2))))"},
 "Python" -> {"import math\ndef A000075(n):\nreturn len(set([2*x**2+3*y**2 for x in range(1+math.isqrt(2**n//2)) for y in range(1+math.isqrt((2**n-2*x**2)//3)) if 0 < 2*x**2+3*y**2 <= 2**n]))\n# _Chai Wah Wu_, Aug 20 2014"}
|>,
 "CrossReferenceIDs" -> {"A002480"},
 "FormattedWLCode" -> <|
 
|>,
 "PureFunction" -> Function[n, Length[Union[Select[Flatten[Table[2*x^2 + 3*y^2, {x, 0, Floor[Sqrt[2^n/2]]}, {y, 0, Floor[Sqrt[2^n/3]]}]], Inequality[0, Less, #1, LessEqual, 2^n] & ]]]],
 "LLMComment" -> "Number of positive integers <= 2^n of the form 2x^2 + 3y^2. Counts representable integers via direct enumeration.",
 "SequenceClassification" -> "NumberTheoretic",
 "Verification" -> $Aborted
|>