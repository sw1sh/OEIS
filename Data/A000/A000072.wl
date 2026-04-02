<|
 "ID" -> "A000072",
 "FormerIDs" -> {"M1063", "N0400"},
 "Revision" -> 18,
 "LastModified" -> "May 06 2015 03:37:19",
 "Sequence" -> {1, 1, 2, 4, 7, 12, 22, 41, 72, 137, 254, 476, 901, 1716, 3274, 6286, 12090, 23331, 45140, 87511, 169972, 330752, 644499, 1257523, 2456736, 4804666, 9405749, 18429828, 36141339, 70928099, 139295793, 273741700, 538277486, 1059051586, 2084763319, 4105924366},
 "Name" -> "Number of positive integers <= 2^n of form x^2 + 4 y^2.",
 "Comments" -> {},
 "References" -> {"N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"D. Shanks and L. P. Schmid, <a href=\"http://dx.doi.org/10.1090/S0025-5718-1966-0210678-1\">Variations on a theorem of Landau. Part I</a>, Math. Comp., 20 (1966), 551-569.", "<a href=\"/index/Qua#quadpop\">Index entries for sequences related to populations of quadratic forms</a>"},
 "Formulae" -> {},
 "Examples" -> {"a(3)=4 since 2^3=8 and 1=1^2, 4=2^2=4*1^2, 5=1^2+4*1^2, 8=2^2+1*1^2."},
 "CrossReferences" -> {},
 "Keywords" -> {"nonn"},
 "Offset" -> {0, 3},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {},
 "MathematicaCode" -> {},
 "MapleCode" -> {},
 "OtherCode" -> <|
 "PARI" -> {"a(n)=if(n<0,0,sum(k=1,2^n,0<sum(y=0,sqrtint(k\\4),issquare(k-4*y^2))))"}
|>,
 "CrossReferenceIDs" -> {},
 "FormattedWLCode" -> <|
 
|>,
 "PureFunction" -> Function[n, Length[Union[Select[Flatten[Table[x^2 + 4*y^2, {x, 0, Floor[Sqrt[2^n]]}, {y, 0, Floor[Sqrt[2^n/4]]}]], Inequality[0, Less, #1, LessEqual, 2^n] & ]]]],
 "LLMComment" -> "Number of positive integers <= 2^n of the form x^2 + 4y^2. Counts representable integers via direct enumeration.",
 "SequenceClassification" -> "NumberTheoretic",
 "Verification" -> $Aborted
|>