<|
 "ID" -> "A000645",
 "FormerIDs" -> {"M1209", "N0467"},
 "Revision" -> 19,
 "LastModified" -> "Feb 01 2022 01:07:09",
 "Sequence" -> {1, 2, 4, 10, 25, 64, 166, 437, 1157, 3087, 8276, 22287, 60230, 163284, 443820, 1209155, 3300890, 9027337, 24727437, 67829684, 186302693, 512301120, 1410237805, 3885803531, 10716571591, 29579231200, 81704634803, 225845362116},
 "Name" -> "Number of alkyls X^{II} C_n H_{2n+1} Y with n carbon atoms.",
 "Comments" -> {},
 "References" -> {"N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"G. Polya, <a href=\"http://dx.doi.org/10.1524/zkri.1936.93.1.415\">Algebraische Berechnung der Anzahl der Isomeren einiger organischer Verbindungen</a>, Zeit. f. Kristall., 93 (1936), 415-443; line 11 of Table I.", "G. Polya, <a href=\"/A000598/a000598_3.pdf\">Algebraische Berechnung der Anzahl der Isomeren einiger organischer Verbindungen</a>,  Zeit. f. Kristall., 93 (1936), 415-443; Table 1, line 11. (Annotated scanned copy)"},
 "Formulae" -> {"G.f.: A(x) = A000598(x)/(1-A000642(x))."},
 "Examples" -> {},
 "CrossReferences" -> {},
 "Keywords" -> {"nonn", "easy"},
 "Offset" -> {0, 2},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {},
 "MathematicaCode" -> {},
 "MapleCode" -> {},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {},
 "LLMComment" -> "Number of alkyls X^{II} C_n H_{2n+1} Y; translated from Java using the generating function A(x)=A000598(x)/(1-A000642(x)).",
 "SequenceClassification" -> "Combinatorial",
 "PureFunction" -> Function[n, SeriesCoefficient[(1 + x + 2*x^2 + 4*x^3 + 8*x^4 + 17*x^5 + 39*x^6 + 89*x^7 + 211*x^8 + 507*x^9 + 1238*x^10 + 3057*x^11 + 7639*x^12 + 19241*x^13 + 48865*x^14 + 124759*x^15 + 320947*x^16 + 830492*x^17 + 2159390*x^18 + 5636903*x^19 + 14779875*x^20 + 38947150*x^21 + 102990930*x^22 + 273171374*x^23 + 726393311*x^24 + 1939251292*x^25 + 5184352771*x^26 + 13896818114*x^27 + 37341076941*x^28 + 100602369153*x^29 + 271740420966*x^30)/(1 - (x + x^2 + 3*x^3 + 8*x^4 + 20*x^5 + 53*x^6 + 143*x^7 + 389*x^8 + 1066*x^9 + 2934*x^10 + 8109*x^11 + 22495*x^12 + 62503*x^13 + 174182*x^14 + 486500*x^15 + 1361201*x^16 + 3815717*x^17 + 10717742*x^18 + 30146482*x^19 + 84926303*x^20 + 239625240*x^21 + 676896492*x^22 + 1913441965*x^23 + 5417206626*x^24 + 15347411977*x^25 + 43525538601*x^26 + 123580384635*x^27 + 350993620455*x^28 + 998969075821*x^29 + 2844610886140*x^30)), {x, 0, n}]]
|>