<|
 "ID" -> "A000644",
 "FormerIDs" -> {},
 "Revision" -> 26,
 "LastModified" -> "Jun 17 2022 03:18:37",
 "Sequence" -> {1, 1, 3, 7, 31, 138, 808, 4956, 33047, 227328, 1614793, 11710299, 86495618, 648399937, 4923728056},
 "Name" -> "Number of loops of length 4n on square grid that turn at each step and return to start in original direction.",
 "Comments" -> {"Loops cannot overlap and rotations and reflections of a given loop are not counted. - _Sean A. Irvine_, Oct 18 2015"},
 "References" -> {"D. E. Knuth, The Texbook, p. 390.", "D. E. Knuth, personal communication."},
 "Links" -> {"Bert Dobbelaere, <a href=\"/A000644/a000644.pdf\">Illustration of initial terms</a>", "Douglas A. Torrance, <a href=\"https://arxiv.org/abs/1906.01541\">Enumeration of planar Tangles</a>, arXiv:1906.01541 [math.CO], 2019."},
 "Formulae" -> {},
 "Examples" -> {},
 "CrossReferences" -> {},
 "Keywords" -> {"nonn", "more", "nice", "walk"},
 "Offset" -> {1, 3},
 "Author" -> "_N. J. A. Sloane_",
 "Extensions" -> {"a(11) from _Sean A. Irvine_, Oct 18 2015", "Offset corrected and a(12)-a(15) from _Bert Dobbelaere_, Jan 11 2020"},
 "MathematicaCode" -> {},
 "MapleCode" -> {},
 "OtherCode" -> <|
 
|>,
 "CrossReferenceIDs" -> {},
 "LLMComment" -> "Number of loops of length 4n on the square grid that turn at every step and are counted up to rotations/reflections; translated from the provided Java backtracking/isomorphism code.",
 "SequenceClassification" -> "Combinatorial",
 "PureFunction" -> Function[n, Module[{NN = 4*n, Nn = 1, S = 2, E = 4, W = 8, NE, SE, NW, SW, NESW, NWSE, options, complement, normalize, rstate, reflVal, rotVal, reflMap, rotMap, canon, search, solutions = Association[], used = Association[]}, NE = BitOr[Nn, E]; SE = BitOr[S, E]; NW = BitOr[Nn, W]; SW = BitOr[S, W]; NESW = BitOr[NE, SW]; NWSE = BitOr[NW, SE, 16]; options = {NE, SE, NW, SW}; complement = Association[Nn -> S, S -> Nn, E -> W, W -> E]; normalize[assoc_] := Module[{pts = Keys[assoc], minx, miny}, minx = Min[pts[[All,1]]]; miny = Min[pts[[All,2]]]; Association[Table[pts[[i]] - {minx, miny} -> assoc[pts[[i]]], {i, Length[pts]}]]]; rstate[assoc_, p_] := Lookup[assoc, p, 0]; reflVal[v_] := Switch[v, NESW, NWSE, NWSE, NESW, NE, NW, NW, NE, SE, SW, SW, SE]; rotVal[v_] := Switch[v, NESW, NWSE, NWSE, NESW, NE, NW, NW, SW, SE, NE, SW, SE]; reflMap[assoc_] := Association[KeyValueMap[{-#1[[1]], #1[[2]]} -> reflVal[#2] & , assoc]]; rotMap[assoc_] := Association[KeyValueMap[{-#1[[2]], #1[[1]]} -> rotVal[#2] & , assoc]]; canon[assoc_] := Module[{norm = normalize[assoc], t, reps}, reps = {norm}; t = norm; Do[t = normalize[rotMap[t]]; AppendTo[reps, t], {3}]; t = normalize[reflMap[assoc]]; AppendTo[reps, t]; Do[t = normalize[rotMap[t]]; AppendTo[reps, t], {3}]; First[SortBy[reps, ToString[InputForm[#1]] & ]]]; search[x_, y_, dir_, remaining_] := Module[{incoming, p, o, prevState, newState, storeState, outgoing, key}, If[remaining == 0, If[x == 0 && y == 0 && dir == S, key = ToString[InputForm[canon[used]]]; solutions[key] = True]; Return[]]; If[y < 0 || x + y > remaining, Return[]]; incoming = complement[dir]; p = {x, y}; Do[If[BitAnd[o, incoming] != 0 && BitAnd[rstate[used, p], o] == 0, prevState = rstate[used, p]; newState = BitOr[prevState, o]; storeState = If[newState == NESW && (o == NW || o == SE), NWSE, newState]; used[p] = storeState; outgoing = BitXor[o, incoming]; Switch[outgoing, Nn, search[x, y + 1, outgoing, remaining - 1], S, search[x, y - 1, outgoing, remaining - 1], E, search[x + 1, y, outgoing, remaining - 1], W, search[x - 1, y, outgoing, remaining - 1]]; If[prevState == 0, KeyDropFrom[used, p], used[p] = prevState]], {o, options}]]; used[{0, 0}] = NE; search[1, 0, E, NN - 1]; Length[solutions]]]
|>