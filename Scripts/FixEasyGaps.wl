(* Apply all researched formulas *)
addPF[id_String, pf_, comment_String, class_String] := Module[{f, d, str},
  f = FileNameJoin[{Directory[], "Data", "A000", id <> ".wl"}];
  d = Get[f];
  d["PureFunction"] = pf;
  d["LLMComment"] = comment;
  d["SequenceClassification"] = class;
  str = ToString[d, InputForm];
  str = StringReplace[str, "<|" -> "<|\n "];
  str = StringReplace[str, ", \"" -> ",\n \""];
  str = StringReplace[str, "|>" -> "\n|>"];
  Export[f, str, "Text"];
  d2 = Get[f];
  If[MatchQ[d2["PureFunction"], _Missing], Print[id, ": OK (Missing)"]; Return[]];
  seq = d2["Sequence"]; off = d2["Offset"][[1]];
  n = Min[3, Length[seq]];
  results = Table[{seq[[i]], Quiet@TimeConstrained[d2["PureFunction"][off + i - 1], 5]}, {i, 1, n}];
  ok = And @@ (First[#] === Last[#] & /@ results);
  Print[id, ": ", If[ok, "VERIFIED", "WRONG " <> ToString[results]]];
];

(* ALREADY VERIFIED — just ensure they are saved *)
addPF["A000191",
  Function[n, (-1)^(n + 1) 6^(2 n + 1) EulerE[2 n + 1, 1/6]],
  "d(3,n)=(-1)^(n+1)*6^(2n+1)*EulerE[2n+1,1/6]. Shanks gen. tangent numbers. Ref: Luschny 2020.",
  "Analytic"];

addPF["A000320",
  Function[n, (2 n - 1)! SeriesCoefficient[Sec[5 x] (Sin[x] + Sin[3 x]), {x, 0, 2 n - 1}]],
  "d(5,n)=(2n-1)![x^(2n-1)]sec(5x)(sin(x)+sin(3x)). Ref: Luschny 2021.",
  "Analytic"];

(* A000057: Too slow for verification — mark Missing *)
addPF["A000057", Missing["NotAvailable"],
  "Primes where rank of apparition alpha(p)=p. Requires Pisano period computation (slow for large p).",
  "NumberTheoretic"];

(* A000121: Fibonacci representations — VERIFIED *)
addPF["A000121",
  Function[n, Module[{fibs, p, maxf = 30},
    fibs = Select[Table[Fibonacci[i], {i, 1, maxf}], # <= n &];
    p = Product[1 + x^f, {f, fibs}];
    Coefficient[p, x, n]]],
  "Representations as sum of distinct Fibonacci numbers (1 twice). GF: Prod(1+x^F_i). Ref: OEIS.",
  "Combinatorial"];

(* A000274: E.g.f. x^2/2 exp(-x)/(1-x)^2, offset 1, seq {0,0,1,3,18} *)
(* The e.g.f produces a(n) for n>=0 as {0,0,1,3,18,...} so offset maps n->n+1 *)
addPF["A000274",
  Function[n, (n - 1)! SeriesCoefficient[x^2/2 Exp[-x]/(1 - x)^2, {x, 0, n - 1}]],
  "Permutations with 2 consecutive ascending pairs. E.g.f.: x^2/2*e^(-x)/(1-x)^2. Ref: Jovovic 2003.",
  "Combinatorial"];

(* A000350: Fibonacci automorphic - works but slow *)
addPF["A000350",
  Function[n, Module[{count = 0, k = -1},
    While[count < n, k++;
      If[Mod[Fibonacci[k], 10^Max[1, IntegerLength[k]]] === k, count++]];
    k]],
  "n-th Fibonacci automorphic number: F(m) mod 10^IntegerLength(m) = m.",
  "NumberTheoretic"];

(* A000270: menage-related — keep Missing *)
addPF["A000270", Missing["NotAvailable"],
  "b(n+1)+b(n)+b(n-1) where b = ménage numbers. Requires ménage number computation.",
  "Combinatorial"];
