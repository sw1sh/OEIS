<|
 "ID" -> "A000077",
 "FormerIDs" -> {"M1095", "N0417"},
 "Revision" -> 21,
 "LastModified" -> "Oct 17 2017 03:59:37",
 "Sequence" -> {1, 1, 2, 4, 8, 13, 24, 42, 76, 140, 257, 483, 907, 1717, 3272, 6261, 12027, 23172, 44769, 86708, 168245, 327073, 636849, 1241720, 2424290, 4738450, 9271396, 18157630, 35591729, 69820804, 137069245, 269270791, 529312776, 1041093937, 2048826229, 4034062310},
 "Name" -> "Number of positive integers <= 2^n of form x^2 + 6 y^2.",
 "Comments" -> {},
 "References" -> {"N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"D. Shanks and L. P. Schmid, <a href=\"http://dx.doi.org/10.1090/S0025-5718-1966-0210678-1\">Variations on a theorem of Landau. Part I</a>, Math. Comp., 20 (1966), 551-569.", "<a href=\"/index/Qua#quadpop\">Index entries for sequences related to populations of quadratic forms</a>"},
 "Formulae" -> {},
 "Examples" -> {"a(3)=4 since 2^3=8 and 1=1^2, 4=2^2, 6=6*1^2, 7=1^2+6*1^2."},
 "CrossReferences" -> {},
 "Keywords" -> {"nonn"},
 "Offset" -> {0, 3},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {},
 "MathematicaCode" -> {},
 "MapleCode" -> {},
 "OtherCode" -> <|
 "PARI" -> {"a(n)=if(n<0,0,sum(k=1,2^n,0<sum(y=0,sqrtint(k\\6),issquare(k-6*y^2))))"}
|>,
 "CrossReferenceIDs" -> {},
 "FormattedWLCode" -> <|
 
|>,
 "PureFunction" -> Function[n, Length[Union[Select[Flatten[Table[x^2 + 6*y^2, {x, 0, Floor[Sqrt[2^n]]}, {y, 0, Floor[Sqrt[2^n/6]]}]], Inequality[0, Less, #1, LessEqual, 2^n] & ]]]],
 "LLMComment" -> "Number of positive integers <= 2^n of the form x^2 + 6y^2. Counts representable integers via direct enumeration.",
 "SequenceClassification" -> "NumberTheoretic",
 "Verification" -> $Aborted
|>