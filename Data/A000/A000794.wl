<|
 "ID" -> "A000794",
 "FormerIDs" -> {"M2143", "N2248"},
 "Revision" -> 46,
 "LastModified" -> "Nov 16 2025 10:19:24",
 "Sequence" -> {1, 2, 24, 3852, 18534400, 4598378639550, 0},
 "Name" -> "Permanent of the Desarguesian projective plane PG(2,n), or 0 if such plane does not exist.",
 "Comments" -> {},
 "References" -> {"H. J. Ryser, Combinatorial Mathematics. Mathematical Association of America, Carus Mathematical Monograph 14, 1963, p. 124.", "N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"Shamil Asgarli and Brian Freidin, <a href=\"https://arxiv.org/abs/2009.13421\">On the proportion of transverse-free plane curves</a>, arXiv:2009.13421 [math.AG], 2020.", "Zeynelabidin Karakaş, <a href=\"https://hdl.handle.net/11511/105942\">Classification of Distinct Maximal Flag Codes of a Prescriped Type and Related Results</a>, PhD Thesis, Middle East Technical University, 2023. See pages 40 and 43.", "Georg Muntingh, <a href=\"/A000794/a000794.txt\">Sage code for constructing the incidence matrix of the projective plane over a finite field of order n, and its permanent.</a>", "Georg Muntingh, <a href=\"/A000794/a000794_2.txt\">Incidence matrix of a projective plane over a finite field of order 2, 3, 4, 5, 7, 8, and 9</a>.", "P. J. Nikolai, <a href=\"http://dx.doi.org/10.1090/S0025-5718-1960-0114764-0\">Permanents of incidence matrices</a>, Math. Comp., 14 (1960), 262-266."},
 "Formulae" -> {},
 "Examples" -> {"From _Georg Muntingh_, Feb 03 2014: (Start)", "The projective plane over a finite field of order 2 has 7 points and 7 lines, for instance meeting with the incidence matrix", "[1 0 0 1 1 0 0]", "[0 1 1 0 1 0 0]", "[1 0 1 0 0 1 0]", "[0 1 0 1 0 1 0]", "[0 0 1 1 0 0 1]", "[1 1 0 0 0 0 1]", "[0 0 0 0 1 1 1]", "which has permanent 24.  (End)"},
 "CrossReferences" -> {},
 "Keywords" -> {"nonn", "more"},
 "Offset" -> {0, 2},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"a(5) from _Georg Muntingh_, Feb 03 2014", "Offset corrected, definition clarified, and a(6)=0 added by _Max Alekseyev_, Nov 15 2025"},
 "MathematicaCode" -> {},
 "MapleCode" -> {},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {},
 "LLMComment" -> "Permanent of the incidence matrix of the Desarguesian projective plane PG(2,n); only defined for prime power n, otherwise 0. No closed-form formula is known.",
 "SequenceClassification" -> "Combinatorial"
|>