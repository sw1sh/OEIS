<|
 "PureFunction" -> Function[n, (1/(3*n))*((n + 2)*(Binomial[3*n, n]/((3*n - 2)*(3*n - 1))) + Total[(EulerPhi[n/#1]*Binomial[3*#1, #1] & ) /@ Most[Divisors[n]]]) + If[EvenQ[n], 0, 2*(n + 1)*(Binomial[3*((n + 1)/2), (n + 1)/2]/(3*(3*n - 1)*(3*n + 1)))]],
 "LLMComment" -> "Computes the number of unrooted nonseparable planar maps with n edges and a distinguished face using a formula by Valery Liskovets.",
 "SequenceClassification" -> "Combinatorial"
|>