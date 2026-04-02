(* ::Package:: *)
(* OEIS Helpers — Shims for PARI/Maple functions not built into WL *)
(* Usage: Needs["OEIS`Helpers`"] or Get["path/to/Helpers.wl"] *)

BeginPackage["OEIS`Helpers`"];

(* === Number-theoretic class numbers === *)
QFBClassNo::usage = "QFBClassNo[d] gives the class number of primitive binary quadratic forms of discriminant d (d < 0). Equivalent to PARI's qfbclassno(d).";

(* === PARI-equivalent shims === *)
(* These are provided for PureFunction expressions that reference PARI idioms *)
IsPrime::usage = "IsPrime[n] returns True if n is prime. Equivalent to PARI's isprime(n).";
Sigma::usage = "Sigma[n] or Sigma[n, k] gives the sum of k-th powers of divisors of n. Equivalent to PARI's sigma(n, k).";
EulerPhiShim::usage = "EulerPhiShim[n] gives Euler's totient function. Wrapper for built-in EulerPhi. Use EulerPhi directly.";
Moebius::usage = "Moebius[n] gives the Möbius function μ(n). Equivalent to PARI's moebius(n).";
BigOmega::usage = "BigOmega[n] gives the number of prime factors of n counted with multiplicity. Equivalent to PARI's bigomega(n).";
SmallOmega::usage = "SmallOmega[n] gives the number of distinct prime factors of n. Equivalent to PARI's omega(n).";
NumDiv::usage = "NumDiv[n] gives the number of divisors of n. Equivalent to PARI's numdiv(n).";
NumbPart::usage = "NumbPart[n] gives the number of partitions of n. Equivalent to PARI's numbpart(n).";
SumDigits::usage = "SumDigits[n] or SumDigits[n, b] gives the sum of digits of n in base b. Equivalent to PARI's sumdigits(n, b).";
HammingWeight::usage = "HammingWeight[n] gives the number of 1s in the binary representation of n. Equivalent to PARI's hammingweight(n).";
Valuation::usage = "Valuation[n, p] gives the p-adic valuation of n. Equivalent to PARI's valuation(n, p).";
Core::usage = "Core[n] gives the squarefree core of n. Equivalent to PARI's core(n).";
KroneckerSymbolShim::usage = "KroneckerSymbolShim[a, b] gives the Kronecker symbol (a/b). Wrapper for built-in KroneckerSymbol. Use KroneckerSymbol directly.";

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

(* === Simple PARI shims — thin wrappers over built-in WL functions === *)
IsPrime[n_Integer] := PrimeQ[n];

Sigma[n_Integer] := DivisorSigma[1, n];
Sigma[n_Integer, k_Integer] := DivisorSigma[k, n];

EulerPhiShim[n_Integer] := EulerPhi[n];

Moebius[n_Integer] := MoebiusMu[n];

BigOmega[n_Integer] := PrimeOmega[n];

SmallOmega[n_Integer] := PrimeNu[n];

NumDiv[n_Integer] := DivisorSigma[0, n];

NumbPart[n_Integer] := PartitionsP[n];

SumDigits[n_Integer] := Total[IntegerDigits[n]];
SumDigits[n_Integer, b_Integer] := Total[IntegerDigits[n, b]];

HammingWeight[n_Integer] := DigitCount[n, 2, 1];

Valuation[n_Integer, p_Integer] := IntegerExponent[n, p];

Core[n_Integer] := With[{f = FactorInteger[Abs[n]]},
  Sign[n] * Times @@ (Power @@@ ({#1, Mod[#2, 2]} & @@@ f))
];

KroneckerSymbolShim[a_Integer, b_Integer] := KroneckerSymbol[a, b];

End[];
EndPackage[];
