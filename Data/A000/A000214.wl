<|
 "ID" -> "A000214",
 "FormerIDs" -> {"M2470", "N0980"},
 "Revision" -> 38,
 "LastModified" -> "Apr 14 2019 02:10:09",
 "Sequence" -> {3, 5, 10, 32, 382, 15768919, 16224999167506438730294, 84575066435667906978109556031081616704183639810103015118},
 "Name" -> "Number of equivalence classes of Boolean functions of n variables under action of AG(n,2).",
 "Comments" -> {"AG denotes affine group."},
 "References" -> {"V. Jovovic, The cycle indices polynomials of some classical groups, Belgrade, 1995, unpublished.", "R. J. Lechner, Harmonic Analysis of Switching Functions, in A. Mukhopadhyay, ed., Recent Developments in Switching Theory, Ac Press, 1971, pp. 121-254, esp. p. 186.", "N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"Kenny Lau, <a href=\"/A000214/b000214.txt\">Table of n, a(n) for n = 1..10</a> (one digit in a(9) corrected by _Georg Fischer_, Apr 13 2019)", "H. Fripertinger, <a href=\"http://www-ang.kfunigraz.ac.at/~fripert/linaffproj.html\">Cycle indices of linear, affine and projective groups</a>, Linear Algebra and Its Applications, 263, 133-156, 1997.", "H. Fripertinger, <a href=\"http://www-ang.kfunigraz.ac.at/~fripert/fga/k1zyklap.html\">Implementation of cycle index of linear group</a>", "M. A. Harrison, <a href=\"http://hdl.handle.net/2027.42/5405\">On the classification of Boolean functions by the general linear and affine groups</a>, Technical Note, (1962).", "M. A. Harrison, <a href=\"https://www.jstor.org/stable/2946369\">On the classification of Boolean functions by the general linear and affine groups</a>, J. Soc. Industrial and Applied Mathematics, 12.2 (1964), 285-299. [This journal later became the SIAM Journal]", "M. A. Harrison, <a href=\"https://doi.org/10.1145/321312.321325\">On asymptotic estimates in switching and automata theory</a>, J. Assoc. Comput. Mach. 13 1966, 151-157.", "Vladeta Jovovic, <a href=\"/A062766/a062766.pdf\">Cycle indices</a>", "<a href=\"/index/Bo#Boolean\">Index entries for sequences related to Boolean functions</a>"},
 "Formulae" -> {},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A000585."},
 "Keywords" -> {"nonn", "nice", "easy"},
 "Offset" -> {1, 1},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"More terms from _Vladeta Jovovic_"},
 "MathematicaCode" -> {},
 "MapleCode" -> {},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {"A000585"},
 "LLMComment" -> "Number of equivalence classes of Boolean functions of n variables under action of AG(n,2); no Mathematica code given, Java calls AffineGroupCycleIndex.cycleIndex(n).apply(1), which requires a substantial affine-group cycle-index implementation not directly recoverable here.",
 "SequenceClassification" -> "Combinatorial",
 "PureFunction" -> Missing["NotAvailable"]
|>