<|
 "ID" -> "A000618",
 "FormerIDs" -> {"M0160", "N0063"},
 "Revision" -> 51,
 "LastModified" -> "Nov 06 2025 03:33:30",
 "Sequence" -> {2, 1, 3, 16, 380, 1227756, 400507805615570, 527471432057653003616766223882064, 11218076601767519586965281984173341005397671421797828020453197626398048},
 "Name" -> "Number of nondegenerate Boolean functions of n variables: For n > 0, a(n) = A000616(n) - A000616(n-1).",
 "Comments" -> {},
 "References" -> {"S. Muroga, Threshold Logic and Its Applications. Wiley, NY, 1971, p. 38, Table 2.3.2. - Row 12.", "N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"Aniruddha Biswas and Palash Sarkar, <a href=\"https://cs.uwaterloo.ca/journals/JIS/VOL28/Biswas/biswas6.html\">Counting Unate and Monotone Boolean Functions Under Restrictions of Balancedness and Non-Degeneracy</a>, J. Int. Seq. (2025) Vol. 28, Art. No. 25.3.4. See p. 5.", "Eiichi Goto and Hidetosi Takahasi, <a href=\"/A000371/a000371_1.pdf\">Some Theorems Useful in Threshold Logic for Enumerating Boolean Functions</a>, in Proceedings International Federation for Information Processing (IFIP) Congress, 1962, pp. 747-752. [Annotated scans of certain pages]", "Saburo Muroga, <a href=\"/A000371/a000371.pdf\">Threshold Logic and Its Applications</a>, Wiley, NY, 1971 [Annotated scans of a few pages]", "Saburo Muroga, T. Tsuboi and C. R. Baugh, <a href=\"/A002077/a002077.pdf\">Enumeration of threshold functions of eight variables</a>, IEEE Trans. Computers, 19 (1970), 818-825. [Annotated scanned copy]", "J. Sklansky, <a href=\"https://doi.org/10.1109/PGEC.1963.263627\">General synthesis of tributary switching networks</a>, IEEE Trans. Elect. Computers, 12 (1963), 464-469.", "<a href=\"/index/Bo#Boolean\">Index entries for sequences related to Boolean functions</a>"},
 "Formulae" -> {"For n > 0, a(n) = A000616(n) - A000616(n-1). - _Charles R Greathouse IV_, Oct 03 2008"},
 "Examples" -> {"From _Michael B. Porter_, Nov 03 2025: (Start)", "The a(2) = 3 classes of Boolean functions of 2 variables are:", "{x OR y, ~x OR y, x OR ~y, ~x OR ~y},", "{x XOR y, ~x XOR y}, and", "{x AND y, ~x AND y, x AND ~y, ~x AND ~y}.", "The degenerate functions x, ~x, y, ~y, 1, and 0 are excluded. (End)"},
 "CrossReferences" -> {"Cf. A000371, A000616, A211705, A211706."},
 "Keywords" -> {"nonn", "nice"},
 "Offset" -> {0, 1},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"Edited and extended by _Charles R Greathouse IV_, Oct 03 2008"},
 "MathematicaCode" -> {},
 "MapleCode" -> {},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {"A000371", "A000616", "A211705", "A211706"},
 "LLMComment" -> "Number of nondegenerate Boolean functions of n variables; implemented from the Java code as first differences of A000616, using the standard inclusion-exclusion formula for A000616.",
 "SequenceClassification" -> "Combinatorial",
 "PureFunction" -> Function[n, If[n == 0, 2, Sum[(-1)^(n - k)*Binomial[n, k]*2^2^k, {k, 0, n}]]]
|>