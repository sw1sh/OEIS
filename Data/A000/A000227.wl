<|
 "ID" -> "A000227",
 "FormerIDs" -> {"M2678", "N1071"},
 "Revision" -> 37,
 "LastModified" -> "Jul 28 2025 18:13:13",
 "Sequence" -> {1, 3, 7, 20, 55, 148, 403, 1097, 2981, 8103, 22026, 59874, 162755, 442413, 1202604, 3269017, 8886111, 24154953, 65659969, 178482301, 485165195, 1318815734, 3584912846, 9744803446, 26489122130, 72004899337, 195729609429, 532048240602, 1446257064291, 3931334297144, 10686474581524},
 "Name" -> "Nearest integer to e^n.",
 "Comments" -> {"x = e^n is the location of the maximum of x^(1/x^(1/n)). One can define another sequence, c(n) as the value of the natural number k that maximizes k^(1/k^(1/n)). Empirically, despite the rounding, c(n) and a(n) match each other until at least n>24500 (see the link). - _Stanislav Sykora_, Jun 06 2014"},
 "References" -> {"Federal Works Agency, Work Projects Administration for the City of NY, Tables of the Exponential Function. National Bureau of Standards, Washington, DC, 1939.", "A. Fletcher, J. C. P. Miller, L. Rosenhead and L. J. Comrie, An Index of Mathematical Tables. Vols. 1 and 2, 2nd ed., Blackwell, Oxford and Addison-Wesley, Reading, MA, 1962, Vol. 1, p. 230.", "N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"T. D. Noe, <a href=\"/A000227/b000227.txt\">Table of n, a(n) for n=0..200</a>", "Stanislav Sykora, <a href=\"/A000227/a000227.txt\">Comments on A000227</a>"},
 "Formulae" -> {},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A000149 (floor e^n), A001671 (e^n rounded up), A002160 (nearest integer to Pi^n)."},
 "Keywords" -> {"nonn", "easy", "nice"},
 "Offset" -> {0, 2},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {},
 "MathematicaCode" -> {"Table[ Round[ N[E^n] ], {n, 0, 30} ]", "Round[E^Range[0,30]] (* _Harvey P. Dale_, Jul 28 2025 *)"},
 "MapleCode" -> {"Digits := 40: [seq(round(exp(n)), n=0..30)];"},
 "OtherCode" -> <|
 "PARI" -> {"apply( A000227(n)=exp(n)\\/1, [0..50]) \\\\ An error message will say so if default(realprecision) must be increased. - _M. F. Hasler_, May 27 2018"}
|>,
 "CrossReferenceIDs" -> {"A000149", "A001671", "A002160"},
 "PureFunction" -> Function[n, Round[E^n]],
 "LLMComment" -> "Nearest integer to e^n, computed directly using Round applied to the exact exponential.",
 "SequenceClassification" -> "Analytic",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 31
|>]
|>