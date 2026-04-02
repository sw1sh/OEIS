<|
 "PureFunction" -> Function[n, Module[{terms = {0, 1, 2, 3, 5, 9, 12, 21, 22, 23, 25, 29, 31, 32, 33, 35, 39, 41, 42, 43, 45, 49, 51, 52, 53, 55, 59, 61, 62, 63, 65, 69, 71, 72, 73, 75, 79, 81, 82, 83, 85, 89, 91, 92, 93, 95, 99, 101}, a}, If[n <= Length[terms], terms[[n]], a = terms; Do[AppendTo[a, a[[-1]] + a[[-46]] - a[[-47]]], {i, Length[terms] + 1, n}]; a[[n]]]]],
 "LLMComment" -> "Numbers whose American English name ends with a vowel; computed using the linear recurrence a(n) = a(n-1) + a(n-46) - a(n-47) seeded with the first 47 known terms.",
 "SequenceClassification" -> "Recursive"
|>