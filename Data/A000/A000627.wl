<|
 "ID" -> "A000627",
 "FormerIDs" -> {"M0674", "N0249"},
 "Revision" -> 20,
 "LastModified" -> "Feb 01 2022 01:06:37",
 "Sequence" -> {1, 1, 1, 2, 3, 5, 7, 13, 20, 35, 55, 96, 156, 267, 438, 747, 1239, 2099, 3498, 5912, 9890, 16677, 27951, 47084, 79019, 133003, 223373, 375824, 631477, 1062160, 1785159, 3002227, 5046641, 8486453, 14266795, 23989770, 40332184, 67816640, 114018876, 191713441, 322330987, 541966582},
 "Name" -> "Number of non-stereoisomeric paraffins with n carbon atoms.",
 "Comments" -> {},
 "References" -> {"N. J. A. Sloane, A Handbook of Integer Sequences, Academic Press, 1973 (includes this sequence).", "N. J. A. Sloane and Simon Plouffe, The Encyclopedia of Integer Sequences, Academic Press, 1995 (includes this sequence)."},
 "Links" -> {"C. M. Blair and H. R. Henze, <a href=\"http://dx.doi.org/10.1021/ja01343a044\">The number of stereoisomeric and non-stereoisomeric paraffin hydrocarbons</a>, J. Amer. Chem. Soc., 54 (4) (1932), 1538-1545.", "C. M. Blair and H. R. Henze, <a href=\"/A000626/a000626.pdf\">The number of stereoisomeric and non-stereoisomeric paraffin hydrocarbons</a>, J. Amer. Chem. Soc., 54 (4) (1932), 1538-1545. (Annotated scanned copy)"},
 "Formulae" -> {"Reference gives recurrence."},
 "Examples" -> {},
 "CrossReferences" -> {"Cf. A000626, A000628."},
 "Keywords" -> {"nonn"},
 "Offset" -> {1, 4},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"Corrected and extended by Tom Zeller (tzellera(AT)aim.com), Jun 01 2006"},
 "MathematicaCode" -> {},
 "MapleCode" -> {},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {"A000626", "A000628"},
 "LLMComment" -> "Number of non-stereoisomeric paraffins with n carbon atoms; translated from the Java code using A000621.",
 "SequenceClassification" -> "Combinatorial",
 "PureFunction" -> Function[n, If[n < 1, Missing["NotAvailable"], Module[{a621}, a621 = CoefficientList[Series[1 + x + (x/6)*((1 + x)*Product[(1 - x^k)^(-a621[[k]]), {k, 1, n}] + 2*(1 + x^2)*Product[(1 - x^(2*k))^(-a621[[k]]), {k, 1, n}] + 2*(1 + x^3)*Product[(1 - x^(3*k))^(-a621[[k]]), {k, 1, n}]), {x, 0, n + 1}], x]; If[EvenQ[n - 1], (a621[[n + 1]] + a621[[(n - 1)/2 + 2]])/2, If[Mod[n - 1, 4] == 0, (a621[[n + 1]] + a621[[(n - 1)/4 + 2]])/2, a621[[n + 1]]/2]]]]],
 "Verification" -> Failure["VerificationFailed", <|
 "TestedTerms" -> 0,
 "Errors" -> {}
|>]
|>