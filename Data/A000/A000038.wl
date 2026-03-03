<|
 "ID" -> "A000038",
 "Sequence" -> {2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0},
 "Name" -> "Twice A000007.",
 "Comments" -> {"Multiplicative with a(p^e) = 0. - _Mitch Harris_, Jun 09 2005", "Also decimal expansion of 1/5, with keyword cons. - _Wolfdieter Lang_, Jan 19 2023"},
 "References" -> {"N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"James Spahlinger, <a href=\"/A000038/b000038.txt\">Table of n, a(n) for n = 0..10000</a>", "Norman L. de Forest, <a href=\"http://www.gutenberg.org/ebooks/3651\">The Square Root of 4 to a Million Places</a>, Project Gutenberg EBook 3651, 2003.", "Daniele A. Gewurz and Francesca Merola, <a href=\"https://cs.uwaterloo.ca/journals/JIS/VOL6/Gewurz/gewurz5.html\">Sequences realized as Parker vectors of oligomorphic permutation groups</a>, J. Integer Seqs., Vol. 6, 2003.", "Chai Wah Wu, <a href=\"https://arxiv.org/abs/1805.07431\">Can machine learning identify interesting mathematics? An exploration using empirically observed laws</a>, arXiv:1805.07431 [cs.LG], 2018.", "Dominika Závacká, Cristina Dalfó, and Miquel Angel Fiol, <a href=\"https://ceur-ws.org/Vol-3792/paper19.pdf\">Integer sequences from k-iterated line digraphs</a>, CEUR: Proc. 24th Conf. Info. Tech. - Appl. and Theory (ITAT 2024) Vol 3792, 156-161. See p. 161, Table 2. See p. 6."},
 "Formulae" -> {"a(n) = 2*A000007(n) = (-1)^A000040(n) + 1. - _Juri-Stepan Gerasimov_, Oct 29 2009"},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A007395, A000007."},
 "Keywords" -> {"easy", "nonn", "mult"},
 "Offset" -> {0, 1},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {},
 "MathematicaCode" -> {"PadRight[{2}, 104] (* or *)", "Array[(-1)^Prime@ # + 1 &, 105] (* _Michael De Vlieger_, Aug 15 2018 *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 "Haskell" -> {"a000038 n = 2 * a000007 n -- _James Spahlinger_, Oct 08 2012"},
 "PARI" -> {"a(n)=if(n,0,2) \\\\ _Charles R Greathouse IV_, Oct 09 2012"}
|>,
 "FormerIDs" -> {"M0004", "#60", "Oct", "23", "2024", "14:34:58"},
 "CrossReferenceIDs" -> {"A000007", "A007395"},
 "FormattedWLCode" -> {"{2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}", "{2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}"},
 "PureFunction" -> "Function[n, Boole[n == 0]*2]",
 "LLMComment" -> "2 if n=0, else 0."
|>