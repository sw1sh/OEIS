<|
 "PureFunction" -> Function[n, Module[{u, vals = {0, 1, 1}, mU = 0, v, w, i, k}, u[i_] := (2*i)!*((2*i + 2)!/(2*i!*(i + 1)!^2*(i + 2)!)); If[n <= 2, vals[[n + 1]], For[i = 1, i <= n, i++, mU += 2*u[i]*x^i; If[i >= 3, v = u[i]; For[k = 1, k < i, k++, w = SeriesCoefficient[(1 + mU)^(2*k), {x, 0, i - k}]; v -= w*vals[[k + 1]]]; vals = Append[vals, v]]]; vals[[n + 1]]]]],
 "LLMComment" -> "Number of 3-edge-connected rooted cubic maps with 2n nodes and a distinguished Hamiltonian cycle; translated from the Java/Mathematica functional-equation coefficient recursion.",
 "SequenceClassification" -> "Combinatorial"
|>