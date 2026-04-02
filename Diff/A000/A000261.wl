<|
 "PureFunction" -> Function[n, If[n < 2, 0, With[{m = n - 1}, Round[Gamma[m]*(m^3 + 6*m^2 + 8*m + 1)*(Exp[-1]/6)]]]],
 "LLMComment" -> "Computes a recurrence sequence a(n) = n*a(n-1) + (n-3)*a(n-2) with a(1)=0, a(2)=1, using the closed-form approximation via the Gamma function and exp(-1) (exact for n>1).",
 "SequenceClassification" -> "Combinatorial"
|>