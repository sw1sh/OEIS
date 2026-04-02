<|
 "ID" -> "A000080",
 "FormerIDs" -> {"M1173", "N0450"},
 "Revision" -> 34,
 "LastModified" -> "Mar 26 2015 06:56:54",
 "Sequence" -> {1, 1, 2, 4, 9, 19, 48, 117, 307, 821, 2277, 6437, 18634, 54775, 163703, 495529, 1518706, 4703848, 14714754, 46444979, 147832051, 474229588, 1532565644},
 "Name" -> "Number of nonisomorphic minimal triangle graphs.",
 "Comments" -> {"Let T be a set of triples (sets of three distinct points) from a set of n points. The graph G(T) has a vertex for each point, with two vertices joined by an edge if the two points belong to one of the triples. Then a(n) is the number of ways to choose T so that G(T) is connected and minimal, meaning that it becomes disconnected if any triple is omitted. - _N. J. A. Sloane_, Jan 22 2014"},
 "References" -> {"N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"R. Bowen, <a href=\"http://dx.doi.org/10.1090/S0025-5718-1967-0223276-1\">The generation of minimal triangle graphs</a>, Math. Comp. 21 (1967), 248-250.", "Martin Fuller, <a href=\"/A000080/a000080.c.txt\">C program</a>", "N. J. A. Sloane, <a href=\"/A000080/a000080.jpg\">Illustration of initial terms</a> (annotated version of figure from Bowen 1967)."},
 "Formulae" -> {},
 "Examples" -> {"The triples on n = 3 through 6 points are (see \"Illustration\" link): 3 : ABC; 4 : ABC, ABD; 5 : ABC, ADE; and ABC, ABD, ABE, 6 : ABD, BCD, DEF; ABC, BCD, DEF; ABF, BCD, DEF; ABC, ABD, ABE, ABF. - _N. J. A. Sloane_, Jan 22 2014"},
 "CrossReferences" -> {"Cf. A048781."},
 "Keywords" -> {"nonn", "more", "nice"},
 "Offset" -> {3, 3},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"Three more terms from Arlin Anderson (starship1(AT)gmail.com)", "a(17)-a(25) from _Martin Fuller_, Mar 23 2015"},
 "MathematicaCode" -> {},
 "MapleCode" -> {},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {"A048781"},
 "FormattedWLCode" -> <|
 
|>,
 "PureFunction" -> Function[n, If[n < 3, Missing["NotAvailable"], minimalTriangleCount[n]]],
 "LLMComment" -> "Number of nonisomorphic minimal triangle graphs; translated and reimplemented from the provided Java algorithm.",
 "SequenceClassification" -> "Combinatorial",
 "Verification" -> Failure["VerificationFailed", <|
 "TestedTerms" -> 23,
 "Errors" -> {"a(3) expected 1 got {'__type': 'Global`minimalTriangleCount', 'value': 'minimalTriangleCount[3]'}", "a(4) expected 1 got {'__type': 'Global`minimalTriangleCount', 'value': 'minimalTriangleCount[4]'}", "a(5) expected 2 got {'__type': 'Global`minimalTriangleCount', 'value': 'minimalTriangleCount[5]'}", "a(6) expected 4 got {'__type': 'Global`minimalTriangleCount', 'value': 'minimalTriangleCount[6]'}", "a(7) expected 9 got {'__type': 'Global`minimalTriangleCount', 'value': 'minimalTriangleCount[7]'}", "a(8) expected 19 got {'__type': 'Global`minimalTriangleCount', 'value': 'minimalTriangleCount[8]'}", "a(9) expected 48 got {'__type': 'Global`minimalTriangleCount', 'value': 'minimalTriangleCount[9]'}", "a(10) expected 117 got {'__type': 'Global`minimalTriangleCount', 'value': 'minimalTriangleCount[10]'}", "a(11) expected 307 got {'__type': 'Global`minimalTriangleCount', 'value': 'minimalTriangleCount[11]'}", "a(12) expected 821 got {'__type': 'Global`minimalTriangleCount', 'value': 'minimalTriangleCount[12]'}"}
|>]
|>