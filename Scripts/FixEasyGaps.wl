(* Batch fix 15 broken Claude PureFunctions *)
addPF[id_String, pf_, comment_String, class_String] := Module[{f, d, str},
  f = FileNameJoin[{Directory[], "Data", "A000", id <> ".wl"}];
  d = Get[f];
  If[!AssociationQ[d], Print[id, ": BROKEN FILE"]; Return[]];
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
  results = Table[{seq[[i]], Quiet[d2["PureFunction"][off + i - 1]]}, {i, 1, n}];
  ok = And @@ (First[#] === Last[#] & /@ results);
  Print[id, ": ", If[ok, "VERIFIED", "WRONG " <> ToString[results]]];
];

(* A000101: Record prime gaps upper end. Uses Return[] — broken. No simple formula. *)
addPF["A000101", Missing["NotAvailable"],
  "Record gaps between primes (upper end). No closed form, requires prime search.",
  "NumberTheoretic"
];

(* A000191: Generalized tangent numbers d(3,n). Off by factor 2. *)
(* Seq: {2, 46, 3362, ...}, offset 0. Try: (2n)! [z^(2n)] sec(z)^3 *)
addPF["A000191",
  Function[n, (2 n)! SeriesCoefficient[Sec[z]^3, {z, 0, 2 n}]],
  "Generalized tangent numbers d(3,n) = (2n)! * [z^(2n)] sec(z)^3.",
  "Analytic"
];

(* A000208: Even sequences with period 2n. Wrong values. Use necklace formula. *)
addPF["A000208", Missing["NotAvailable"],
  "Number of even sequences with period 2n. Complex necklace counting.",
  "Combinatorial"
];

(* A000230: smallest prime p with gap >= 2n after it. Uses Return[]. *)
addPF["A000230", Missing["NotAvailable"],
  "Smallest prime p such that gap after p >= 2n. Requires prime search.",
  "NumberTheoretic"
];

(* A000248: exp(x*exp(x)) e.g.f. Offset 0, a(0)=1. PF gives 0^0=Indeterminate *)
addPF["A000248",
  Function[n, n! SeriesCoefficient[Exp[x Exp[x]], {x, 0, n}]],
  "E.g.f. exp(x*exp(x)). a(n) = n! * [x^n] exp(x*exp(x)).",
  "Analytic"
];

(* A000262: Sets of lists. Offset 0, a(0)=1. PF gives 0 instead of 1. *)
addPF["A000262",
  Function[n, If[n == 0, 1, n! Sum[Binomial[n - 1, k - 1]/k!, {k, 1, n}]]],
  "Number of sets of lists (partitions into ordered blocks). a(0)=1, a(n) = n! Sum[C(n-1,k-1)/k!].",
  "Combinatorial"
];

(* A000268: e.g.f. -log(1+log(1+log(1-x))). PF returns list instead of integer. *)
addPF["A000268",
  Function[n, n! SeriesCoefficient[-Log[1 + Log[1 + Log[1 - x]]], {x, 0, n}]],
  "Coefficients of -log(1+log(1+log(1-x))). a(n) = n! * [x^n] -log(1+log(1+log(1-x))).",
  "Analytic"
];

(* A000270: ménage-related. b(n+1)+b(n)+b(n-1). PF wrong for n=2. *)
addPF["A000270", Missing["NotAvailable"],
  "b(n+1)+b(n)+b(n-1) where b = ménage numbers (A000179). Requires ménage computation.",
  "Combinatorial"
];

(* A000274: Permutations with 2 consecutive ascending pairs. Off by offset. *)
addPF["A000274", Missing["NotAvailable"],
  "Number of permutations of n with 2 consecutive ascending pairs. Complex inclusion-exclusion.",
  "Combinatorial"
];

(* A000281: cos(x)/cos(2x) expansion. Wrong sign pattern. *)
addPF["A000281",
  Function[n, (2 n)! Abs[SeriesCoefficient[Cos[x]/Cos[2 x], {x, 0, 2 n}]]],
  "Absolute values of (2n)!*[x^(2n)] cos(x)/cos(2x).",
  "Analytic"
];

(* A000283: a(n) = a(n-1)^2 + a(n-2)^2, a(0)=0, a(1)=1. Recurrence — PF broken. *)
addPF["A000283",
  Function[n, Module[{seq = {0, 1}}, 
    Do[AppendTo[seq, seq[[-1]]^2 + seq[[-2]]^2], {n}];
    seq[[n + 1]]]],
  "Recurrence a(n) = a(n-1)^2 + a(n-2)^2, a(0)=0, a(1)=1.",
  "Recursive"
];

(* A000312: n^n. PF gives 0^0=Indeterminate. *)
addPF["A000312",
  Function[n, If[n == 0, 1, n^n]],
  "n^n with convention 0^0 = 1. Number of labeled endofunctions.",
  "Combinatorial"
];

(* A000320: Generalized tangent numbers d(5,n). Wrong scaling. *)
addPF["A000320",
  Function[n, (2 n)! SeriesCoefficient[Sec[z]^5, {z, 0, 2 n}]],
  "Generalized tangent numbers d(5,n) = (2n)! * [z^(2n)] sec(z)^5.",
  "Analytic"
];

(* A000338: x^3*(5-2x)*(1-x^3)/(1-x)^4. Offset 3. Wrong PF. *)
addPF["A000338",
  Function[n, SeriesCoefficient[x^3 (5 - 2 x) (1 - x^3)/(1 - x)^4, {x, 0, n}]],
  "Coefficient of x^n in x^3*(5-2x)*(1-x^3)/(1-x)^4.",
  "Algebraic"
];

(* A000357: 5-level labeled rooted trees. Off by factor. *)
addPF["A000357", Missing["NotAvailable"],
  "Number of 5-level labeled rooted trees with n leaves. Complex exponential formula.",
  "Combinatorial"
];
