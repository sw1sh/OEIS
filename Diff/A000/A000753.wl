<|
 "PureFunction" -> Function[n, CoefficientList[Series[E^(2*x)*(BesselI[0, 2*x] - BesselI[1, 2*x])*(Sec[x] + Tan[x]), {x, 0, n + 1}], x][[n + 1]]*n!],
 "LLMComment" -> "Boustrophedon transform of Catalan numbers, computed via the e.g.f. (sec(x)+tan(x))*exp(2x)*(BesselI(0,2x)-BesselI(1,2x)) by extracting the n-th Taylor coefficient times n!.",
 "SequenceClassification" -> "Combinatorial"
|>