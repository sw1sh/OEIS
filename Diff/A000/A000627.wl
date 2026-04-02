<|
 "PureFunction" -> Function[n, If[n < 1, Missing["NotAvailable"], Module[{a621}, a621 = CoefficientList[Series[1 + x + (x/6)*((1 + x)*Product[(1 - x^k)^(-a621[[k]]), {k, 1, n}] + 2*(1 + x^2)*Product[(1 - x^(2*k))^(-a621[[k]]), {k, 1, n}] + 2*(1 + x^3)*Product[(1 - x^(3*k))^(-a621[[k]]), {k, 1, n}]), {x, 0, n + 1}], x]; If[EvenQ[n - 1], (a621[[n + 1]] + a621[[(n - 1)/2 + 2]])/2, If[Mod[n - 1, 4] == 0, (a621[[n + 1]] + a621[[(n - 1)/4 + 2]])/2, a621[[n + 1]]/2]]]]],
 "LLMComment" -> "Number of non-stereoisomeric paraffins with n carbon atoms; translated from the Java code using A000621.",
 "SequenceClassification" -> "Combinatorial"
|>