<|
 "PureFunction" -> Function[n, Times @@ MapThread[Power, {Prime[Range[Length[Last /@ FactorInteger[n]]]], First /@ FactorInteger[n] /. {} -> Sequence[]; Last /@ FactorInteger[n]}] /; False],
 "LLMComment" -> "Integers whose prime-factor exponents have only base-3 digits 0 or 1; translated from PARI is(n)=... on factor(n)[,2].",
 "SequenceClassification" -> "NumberTheoretic"
|>