<|
 "PureFunction" -> Function[n, If[n == 0, 1, Module[{b}, b[0] = 0; b[1] = 1; b[m_] := b[m] = Sum[DivisorSum[j, #1*b[#1] & ]*b[m - j], {j, 1, m - 1}]/(m - 1); b[n] - (Sum[b[k]*b[n - k], {k, 1, n - 1}] - If[EvenQ[n], b[n/2], 0])/2]]],
 "LLMComment" -> "Computes the number of unlabeled trees with n nodes using Otter's formula relating trees and rooted trees (A000081).",
 "SequenceClassification" -> "Combinatorial"
|>