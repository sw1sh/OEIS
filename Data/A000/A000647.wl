<|
 "ID" -> "A000647",
 "FormerIDs" -> {"M2018", "N0798"},
 "Revision" -> 17,
 "LastModified" -> "Feb 01 2022 01:07:41",
 "Sequence" -> {1, 2, 12, 32, 110, 310, 920, 2558, 7177, 19660, 53864, 146180, 396296, 1070296, 2888662, 7785856, 20982905, 56536762, 152378548, 410825678, 1108224556, 2991244712, 8079252116, 21837144430, 59066580606, 159886668880, 433122375508},
 "Name" -> "Alkyl naphthalenes C_{n+10} H_{2n+8} with n+10 carbon atoms.",
 "Comments" -> {},
 "References" -> {"N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"G. Polya, <a href=\"http://dx.doi.org/10.1524/zkri.1936.93.1.415\">Algebraische Berechnung der Anzahl der Isomeren einiger organischer Verbindungen</a>, Zeit. f. Kristall., 93 (1936), 415-443; line 14 of Table I.", "G. Polya, <a href=\"/A000598/a000598_3.pdf\">Algebraische Berechnung der Anzahl der Isomeren einiger organischer Verbindungen</a>,  Zeit. f. Kristall., 93 (1936), 415-443; Table I, line 14. (Annotated scanned copy)"},
 "Formulae" -> {"G.f.: A(x) = (A000598(x)^8 + 3*A000598(x^2)^4)/4."},
 "Examples" -> {},
 "CrossReferences" -> {},
 "Keywords" -> {"nonn", "easy"},
 "Offset" -> {0, 2},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"Additional comments from Bruce Corrigan, Nov 04 2002"},
 "MathematicaCode" -> {},
 "MapleCode" -> {},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {},
 "LLMComment" -> "Alkyl naphthalenes; translated from Java/g.f. using A(x) = (A000598(x)^8 + 3*A000598(x^2)^4)/4 with A000598 as alkyl benzenes generating function.",
 "SequenceClassification" -> "Combinatorial",
 "PureFunction" -> Function[n, SeriesCoefficient[(Series[Sum[A000598PF[k]*x^k, {k, 0, n}], {x, 0, n}]^8 + 3*Series[Sum[A000598PF[k]*x^(2*k), {k, 0, Floor[n/2]}], {x, 0, n}]^4)/4, {x, 0, n}]]
|>