<|
 "PureFunction" -> Function[n, If[n <= 3, n - 1, Module[{perms, run}, run[p_] := Module[{a = p, len = 0, m}, While[First[a] != 1, m = First[a]; a = Join[Reverse[Take[a, m]], Drop[a, m]]; len++]; If[a === Range[Length[a]], len, -Infinity]]; perms = Select[Permutations[Range[n]], First[#1] != 1 && First[#1] != n & ]; Max[Prepend[run /@ perms, 0]]]]],
 "LLMComment" -> "Topswops (2): maximum number of prefix-reversal steps until 1 reaches the top, restricted to permutations that end sorted; translated from the Java/Python code.",
 "SequenceClassification" -> "Combinatorial"
|>