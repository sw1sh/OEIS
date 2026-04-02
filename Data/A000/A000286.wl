<|
 "ID" -> "A000286",
 "FormerIDs" -> {"M3251", "N1312"},
 "Revision" -> 18,
 "LastModified" -> "Oct 17 2017 05:52:26",
 "Sequence" -> {0, 1, 1, 4, 5, 11, 20, 36, 65, 119, 218, 412, 770, 1466, 2784, 5322, 10226, 19691, 38048, 73665, 142927, 277822, 540851, 1054502, 2058507, 4023164, 7871226, 15414517, 30213010, 59266164, 116343183, 228545303, 449240025, 883569304, 1738768584, 3423466797, 6743729031},
 "Name" -> "Number of positive integers <= 2^n of form 2 x^2 + 5 y^2.",
 "Comments" -> {},
 "References" -> {"N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"D. Shanks and L. P. Schmid, <a href=\"http://dx.doi.org/10.1090/S0025-5718-1966-0210678-1\">Variations on a theorem of Landau. Part I</a>, Math. Comp., 20 (1966), 551-569.", "<a href=\"/index/Qua#quadpop\">Index entries for sequences related to populations of quadratic forms</a>"},
 "Formulae" -> {},
 "Examples" -> {},
 "CrossReferences" -> {},
 "Keywords" -> {"nonn"},
 "Offset" -> {0, 4},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {},
 "MathematicaCode" -> {},
 "MapleCode" -> {},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {},
 "LLMComment" -> "Counts positive integers <= 2^n representable as 2 x^2 + 5 y^2; translated from the Java constructor super(2, 5).",
 "SequenceClassification" -> "NumberTheoretic",
 "PureFunction" -> Function[n, Count[DeleteDuplicates[Flatten[Table[2*x^2 + 5*y^2, {x, 0, Floor[Sqrt[2^n/2]]}, {y, 0, Floor[Sqrt[2^n/5]]}]]], k_ /; Inequality[0, Less, k, LessEqual, 2^n]]]
|>