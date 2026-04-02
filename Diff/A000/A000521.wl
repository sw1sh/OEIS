<|
 "PureFunction" -> Function[n, With[{tau = Log[q]/(2*Pi*I)}, SeriesCoefficient[Series[1728*KleinInvariantJ[tau], {q, 0, n}], {q, 0, n}]] /. q -> E^(2*Pi*I*tau)],
 "LLMComment" -> "Coefficients of the j-invariant (Klein's elliptic modular function) expanded as a Laurent series in q=e^(2*Pi*i*tau); computed via Mathematica's KleinInvariantJ with offset -1 (so a(n) is the coefficient of q^(n+1) in the q-expansion starting at q^{-1})",
 "SequenceClassification" -> "Analytic"
|>