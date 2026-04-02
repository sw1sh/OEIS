<|
 "ID" -> "A000334",
 "FormerIDs" -> {"M3858", "N1580"},
 "Revision" -> 53,
 "LastModified" -> "Nov 05 2025 15:21:38",
 "Sequence" -> {1, 5, 15, 45, 120, 326, 835, 2145, 5345, 13220, 32068, 76965, 181975, 425490, 982615, 2245444, 5077090, 11371250, 25235790, 55536870, 121250185, 262769080, 565502405, 1209096875, 2569270050, 5427963902, 11404408525, 23836421895, 49573316740, 102610460240},
 "Name" -> "Number of 4-dimensional partitions of n.",
 "Comments" -> {},
 "References" -> {"N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"Suresh Govindarajan, <a href=\"/A000334/b000334.txt\">Table of n, a(n) for n = 1..40</a>", "A. O. L. Atkin, P. Bratley, I. G. McDonald and J. K. S. McKay, <a href=\"/A000219/a000219.pdf\">Some computations for m-dimensional partitions</a>, Proc. Camb. Phil. Soc., 63 (1967), 1097-1100. [Annotated scanned copy], <a href=\"http://dx.doi.org/10.1017/S0305004100042171\">DOI</a>", "S. Balakrishnan, S. Govindarajan and N. S. Prabhakar, <a href=\"https://arxiv.org/abs/1105.6231\">On the asymptotics of higher-dimensional partitions</a>, arXiv:1105.6231 [cond-mat.stat-mech], 2011.", "S. P. Naveen, <a href=\"http://www.physics.iitm.ac.in/~suresh/theses/NaveenThesis.pdf\">On The Asymptotics of Some Counting Problems in Physics</a>, Thesis, Bachelor of Technology, Department of Physics, Indian Institute of Technology, Madras, May 2011."},
 "Formulae" -> {},
 "Examples" -> {"From _Gus Wiseman_, Jan 23 2019: (Start)", "The a(1) = 1 through a(3) = 15 four-dimensional partitions, represented as chains of chains of chains of integer partitions:", "(((1)))  (((2)))         (((3)))", "(((11)))        (((21)))", "(((1)(1)))      (((111)))", "(((1))((1)))    (((2)(1)))", "(((1)))(((1)))  (((11)(1)))", "(((2))((1)))", "(((1)(1)(1)))", "(((11))((1)))", "(((2)))(((1)))", "(((1)(1))((1)))", "(((11)))(((1)))", "(((1))((1))((1)))", "(((1)(1)))(((1)))", "(((1))((1)))(((1)))", "(((1)))(((1)))(((1)))", "(End)"},
 "CrossReferences" -> {"Cf. A000219 (2-dim), A000293 (3-dim), A000390 (5-dim), A096751 (k-dim).", "Cf. A002974, A007714, A050340."},
 "Keywords" -> {"nonn", "nice"},
 "Offset" -> {1, 2},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"More terms from _Sean A. Irvine_, Nov 14 2010"},
 "MathematicaCode" -> {"trans[x_]:=If[x=={},{},Transpose[x]];", "levptns[n_,k_]:=If[k==1,IntegerPartitions[n],Join@@Table[Select[Tuples[levptns[#,k-1]&/@y],And@@(GreaterEqual@@@trans[Flatten/@(PadRight[#,ConstantArray[n,k-1]]&/@#)])&],{y,IntegerPartitions[n]}]];", "Table[Length[levptns[n,4]],{n,8}] (* _Gus Wiseman_, Jan 24 2019 *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {"A000219", "A000293", "A000390", "A002974", "A007714", "A050340", "A096751"},
 "LLMComment" -> "Number of 4-dimensional partitions of n; translated directly from the provided Mathematica code using levptns[n,4].",
 "SequenceClassification" -> "Combinatorial",
 "PureFunction" -> Function[n, Length[levptns[n, 4]]]
|>