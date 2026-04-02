(* ::Package:: *)
(* OEIS Helpers — Non-trivial shims for PARI/Maple functions *)
(* Usage: Get["path/to/Helpers.wl"] or Needs["OEIS`Helpers`"] *)

BeginPackage["OEIS`Helpers`"];

(* === Non-trivial helpers (no built-in WL equivalent) === *)
QFBClassNo::usage = "QFBClassNo[d] gives the class number of primitive binary quadratic forms of discriminant d (d < 0). Equivalent to PARI's qfbclassno(d).";
Core::usage = "Core[n] gives the squarefree core of n (product of primes with odd exponent). Equivalent to PARI's core(n).";
SumDigits::usage = "SumDigits[n] or SumDigits[n, b] gives the sum of digits of n in base b. Equivalent to PARI's sumdigits(n, b). Note: WL's DigitSum exists in v13.1+ but has reversed argument order.";
HammingWeight::usage = "HammingWeight[n] gives the number of 1s in the binary representation of n. Equivalent to PARI's hammingweight(n).";

Begin["`Private`"];

(* === QFBClassNo — quadratic form class number === *)
(* Count primitive reduced binary quadratic forms of negative discriminant d *)
QFBClassNo[d_Integer /; d < 0 && Mod[d, 4] <= 1] := Module[{D4 = -d},
  Count[
    Flatten[Table[
      Module[{c = (b^2 + D4)/(4 a)},
        If[IntegerQ[c] && c >= a &&
           If[c == a, b >= 0, True] &&
           GCD[a, b, c] == 1,
          1, Nothing]
      ],
      {a, 1, Floor[Sqrt[D4/3]]}, {b, -a + 1, a}], 1],
    1]
];

(* Catch malformed discriminants *)
QFBClassNo[d_Integer /; d >= 0] := 0;

(* === Core — squarefree core === *)
Core[n_Integer] := With[{f = FactorInteger[Abs[n]]},
  Sign[n] * Times @@ (Power @@@ ({#1, Mod[#2, 2]} & @@@ f))
];

(* === SumDigits — digit sum with optional base === *)
SumDigits[n_Integer] := Total[IntegerDigits[n]];
SumDigits[n_Integer, b_Integer] := Total[IntegerDigits[n, b]];

(* === HammingWeight — popcount === *)
HammingWeight[n_Integer] := DigitCount[n, 2, 1];

End[];
EndPackage[];
