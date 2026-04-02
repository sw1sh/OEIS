<|
 "ID" -> "A000655",
 "FormerIDs" -> {},
 "Revision" -> 33,
 "LastModified" -> "Jun 26 2024 09:33:32",
 "Sequence" -> {1, 3, 5, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4},
 "Name" -> "a(n) = number of letters in a(n-1), a(1) = 1 (in English).",
 "Comments" -> {"Decimal expansion of 1219/900. - _Elmo R. Oliveira_, May 05 2024"},
 "References" -> {},
 "Links" -> {"<a href=\"/index/Rec#order_01\">Index entries for linear recurrences with constant coefficients</a>, signature (1)."},
 "Formulae" -> {"a(n) = 4 for n > 3, with a(1) = 1, a(2) = 3 and a(3) = 5. - _Wesley Ivan Hurt_, Oct 03 2020", "E.g.f.: - 4 - 3*x - (1/2)*x^2 + (1/6)*x^3 + 4*exp(x). - _Alejandro J. Becerra Jr._, Feb 17 2021", "G.f.: x*(1+2*x+2*x^2-x^3)/(1-x). - _Elmo R. Oliveira_, Jun 25 2024"},
 "Examples" -> {"One, three, five, four, four, four, ..."},
 "CrossReferences" -> {"Cf. A005589 (number of letters).", "Cf. A061504 (French), A101432 (Spanish), A328263 (Polish)."},
 "Keywords" -> {"nonn", "word", "easy"},
 "Offset" -> {1, 2},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {},
 "MathematicaCode" -> {"Nest[Append[#, StringLength@ IntegerName[#[[-1]], \"Words\"]] &, {1}, 105] (* _Michael De Vlieger_, Feb 17 2021 *)"},
 "MapleCode" -> {},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {"A005589", "A061504", "A101432", "A328263"},
 "PureFunction" -> Function[n, {1, 3, 5, 4}[[Min[n, 4]]]],
 "LLMComment" -> "Sequence where a(n) counts letters in English name of a(n-1), starting at 1; stabilizes at 4 ('four') after n=3, implemented via lookup.",
 "SequenceClassification" -> "Other",
 "Verification" -> Success["Verified", <|
 "TestedTerms" -> 80
|>]
|>