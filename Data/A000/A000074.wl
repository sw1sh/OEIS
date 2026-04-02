<|
 "ID" -> "A000074",
 "FormerIDs" -> {"M1077", "N0407"},
 "Revision" -> 29,
 "LastModified" -> "May 01 2022 07:26:15",
 "Sequence" -> {1, 1, 2, 4, 7, 13, 25, 43, 83, 157, 296, 564, 1083, 2077, 4006, 7733, 14968, 29044, 56447, 109864, 214197, 418080, 816907, 1598040, 3129063, 6132106, 12027122, 23606527, 46366165, 91127332, 179207074, 352615528, 694182554, 1367278759},
 "Name" -> "Number of odd integers <= 2^n of form x^2 + y^2.",
 "Comments" -> {"First differences of A000050. - _Jean-François Alcover_, Mar 19 2014"},
 "References" -> {"N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"Seth A. Troisi, <a href=\"/A000074/b000074.txt\">Table of n, a(n) for n = 1..50</a>", "Daniel Shanks, <a href=\"http://dx.doi.org/10.1090/S0025-5718-1964-0159174-9\">The second-order term in the asymptotic expansion of B(x)</a>, Math. Comp., 18 (1964), 75-86.", "<a href=\"/index/Qua#quadpop\">Index entries for sequences related to populations of quadratic forms</a>"},
 "Formulae" -> {},
 "Examples" -> {"a(4)=4 since 2^4=16 and 1=1^2, 5=1^2+2^2, 9=3^2, 13=2^2+3^2."},
 "CrossReferences" -> {"Cf. A000050."},
 "Keywords" -> {"nonn"},
 "Offset" -> {1, 3},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"9 more terms from _Sean A. Irvine_, Sep 14 2009"},
 "MathematicaCode" -> {},
 "MapleCode" -> {},
 "OtherCode" -> <|
 "PARI" -> {"a(n)=if(n<0,0,sum(k=1,2^(n-1),0<sum(y=0,sqrtint(2*k-1),issquare(2*k-1-y^2))))"}
|>,
 "CrossReferenceIDs" -> {"A000050"},
 "FormattedWLCode" -> <|
 
|>,
 "PureFunction" -> Function[n, Length[Select[Range[1, 2^n, 2], SquaresR[2, #1] > 0 & ]]],
 "LLMComment" -> "Number of odd positive integers <= 2^n representable as a sum of 2 squares. Uses SquaresR[2,k] to test representability.",
 "SequenceClassification" -> "NumberTheoretic",
 "Verification" -> $Aborted
|>