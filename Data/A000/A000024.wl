<|
 "ID" -> "A000024",
 "Sequence" -> {1, 1, 2, 2, 7, 10, 20, 36, 65, 118, 221, 409, 776, 1463, 2788, 5328, 10222, 19714, 38054, 73685, 142944, 277838, 540889, 1054535, 2058537, 4023278, 7871313, 15414638, 30213190, 59266422, 116343776, 228545682, 449240740, 883570480, 1738769611, 3423469891, 6743730746},
 "Name" -> "Number of positive integers <= 2^n of form x^2 + 10 y^2.",
 "Comments" -> {},
 "References" -> {"N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"D. Shanks and L. P. Schmid, <a href=\"http://dx.doi.org/10.1090/S0025-5718-1966-0210678-1\">Variations on a theorem of Landau. Part I</a>, Math. Comp., 20 (1966), 551-569.", "<a href=\"/index/Qua#quadpop\">Index entries for sequences related to populations of quadratic forms</a>"},
 "Formulae" -> {},
 "Examples" -> {},
 "CrossReferences" -> {},
 "Keywords" -> {"nonn"},
 "Offset" -> {0, 3},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {},
 "MathematicaCode" -> {"Table[Length[Select[Range[2^n], Function[m, Reduce[x^2 + 10 y^2 == m, {x, y}, Integers] =!= False]]], {n, 1, 10}]"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 "PARI" -> {"a(n)=local(A);if(n<0,0,A=qfrep([1,0;0,10],2^n);sum(k=1,2^n,A[k]!=0))"}
|>,
 "FormerIDs" -> {"M0368", "N0139", "#19", "Oct", "17", "2017", "03:58:56"},
 "CrossReferenceIDs" -> {},
 "FormattedWLCode" -> {"Table[Length[Select[Range[2^n], Function[m, Reduce[x^2 + 10*y^2 == m, {x, y}, Integers] =!= False]]], {n, 1, 10}]"},
 "PureFunction" -> Missing["NotAvailable"],
 "LLMComment" -> "Brute-force counting of positive integers <= 2^n representable as x^2 + 10*y^2. Slow for large n."
|>