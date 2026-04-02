<|
 "ID" -> "A000801",
 "FormerIDs" -> {"M1015", "N0381"},
 "Revision" -> 29,
 "LastModified" -> "Feb 01 2022 02:34:57",
 "Sequence" -> {2, 4, 6, 10, 16, 26, 44, 76, 132, 234, 420, 761, 1391, 2561, 4745, 8841, 16551, 31114, 58708, 111136, 211000, 401650, 766372, 1465422, 2807599, 5388709, 10359735, 19946715, 38459505, 74250899, 143524565, 277742293, 538043341, 1043333611, 2025040421},
 "Name" -> "a(n) = Sum_{k = 1..n} floor(2^k / k).",
 "Comments" -> {},
 "References" -> {"N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"T. D. Noe, <a href=\"/A000801/b000801.txt\">Table of n, a(n) for n = 1..500</a>"},
 "Formulae" -> {},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A000799."},
 "Keywords" -> {"nonn"},
 "Offset" -> {1, 1},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {},
 "MathematicaCode" -> {"Table[Sum[Floor[2^k/k], {k, n}], {n, 30}] (* _T. D. Noe_, Jun 20 2012 *)"},
 "MapleCode" -> {"A000801 := proc(n) local k; sum(floor(2^k/k),k=1..n); end;"},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {"A000799"},
 "PureFunction" -> Function[n, Sum[Floor[2^k/k], {k, 1, n}]],
 "LLMComment" -> "Computes the cumulative sum of floor(2^k/k) for k from 1 to n, implemented directly as a closed-form finite sum.",
 "SequenceClassification" -> "Arithmetic",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 35
|>]
|>