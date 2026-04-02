<|
 "PureFunction" -> Function[n, Coefficient[CycleIndexPolynomial[SymmetricGroup[4], Array[x, 4]] /. x[k_] :> Normal[Series[Sum[If[j == 0, 0, a598[j]*x^(k*j)], {j, 0, Quotient[n, k]}], {x, 0, n}]], x^n]],
 "LLMComment" -> "Number of acyclic quaternary ammonium ions with n carbon atoms; translated from the Java code using the S4 cycle index applied to the generating function for A000598.",
 "SequenceClassification" -> "Combinatorial"
|>