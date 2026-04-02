<|
 "PureFunction" -> Function[n, Sum[If[k < n - k, A000642[k + 1]*A000642[n - k + 1], A000642[k + 1]*((A000642[k + 1] + 1)/2)], {k, 1, Floor[n/2]}]],
 "LLMComment" -> "Number of ethylene derivatives with n carbon atoms; translated using the given summation with b(n)=A000642(n) and implemented A000642 from its standard generating function.",
 "SequenceClassification" -> "Combinatorial"
|>