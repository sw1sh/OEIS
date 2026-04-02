<|
 "PureFunction" -> Function[n, If[n < 1, 0, Times @@ (Which[#1 == 1, 1, #1 == 2, 2*Boole[#2 == 1], Mod[#1, 4] == 1, 2, True, 0] & ) @@@ FactorInteger[n]]],
 "LLMComment" -> "Number of fixed points of Gamma_0(n) of type i; translated directly from the Mathematica code a[n_].",
 "SequenceClassification" -> "NumberTheoretic"
|>