(* Fix the failed PureFunctions with correct offset handling *)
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
  n = Min[5, Length[seq]];
  results = Table[{seq[[i]], Quiet[d2["PureFunction"][off + i - 1]]}, {i, 1, n}];
  ok = And @@ (First[#] === Last[#] & /@ results);
  Print[id, ": ", If[ok, "VERIFIED", "WRONG " <> ToString[results]]];
];

(* A000036: lattice circle problem P(n) record values — too complex, skip *)
addPF["A000036", Missing["NotAvailable"],
  "Gauss circle problem: record values of P(n) = A(n) - Pi*n. No simple closed form.",
  "NumberTheoretic"
];

(* A000076: offset 0, a(n) = count of k<=2^n with 4x^2+4xy+5y^2=k... too slow direct enum *)
addPF["A000076", Missing["NotAvailable"],
  "Count of integers <= 2^n of form 4x^2+4xy+5y^2. Requires quadratic form enumeration.",
  "NumberTheoretic"
];

(* A000378: n-th number that is sum of 3 squares. offset 1 seq {0,1,2,3,4,...} *)
(* Not of the form 4^a(8b+7): a(n) = n-th such integer *)
addPF["A000378",
  Function[n, Module[{count = 0, k = -1},
    While[count < n, k++;
      If[!IntegerQ[k/4^IntegerExponent[k, 4]] || Mod[k/4^IntegerExponent[k, 4], 8] =!= 7, count++]];
    k]],
  "n-th nonneg int representable as sum of 3 squares (not of form 4^a(8b+7)). Legendre's theorem.",
  "NumberTheoretic"
];

(* A000379: n-th number with even parity of 1-bits in exponents. offset 1, seq {1,6,8,10,12} *)
addPF["A000379",
  Function[n, Module[{count = 0, k = 0},
    While[count < n, k++;
      If[EvenQ[Total[DigitCount[#, 2, 1] & /@ If[k == 1, {}, FactorInteger[k][[All, 2]]]]], count++]];
    k]],
  "n-th number with even total 1-bits in exponents of prime factorization. 1 has 0 bits (even).",
  "NumberTheoretic"
];
