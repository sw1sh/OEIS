<|
 "PureFunction" -> Function[n, Sum[Min[2^k, 2^2^(n - k) - 1], {k, 0, n}]],
 "LLMComment" -> "Maximal DFA states for binary alphabet words of length n; computed via the closed-form sum Min[2^k, 2^(2^(n-k))-1] over k from 0 to n.",
 "SequenceClassification" -> "Combinatorial"
|>