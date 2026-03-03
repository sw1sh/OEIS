(* ::Script:: *)
(* GenerateReport.wl — Build and deploy a public cloud report of OEIS enrichment status *)
(* Usage: wolframscript -f Scripts/GenerateReport.wl [dataDir] [maxSequences] *)

$rootDir = DirectoryName[DirectoryName[$InputFileName]];

$dataDir = If[Length[$ScriptCommandLine] >= 2, $ScriptCommandLine[[2]],
  FileNameJoin[{$rootDir, "Data"}]];
$maxSeq = If[Length[$ScriptCommandLine] >= 3, ToExpression[$ScriptCommandLine[[3]]], 50];

Print["OEIS Report Generator"];
Print["  Data dir: ", $dataDir];

(* ===== Load data ===== *)

$dataFiles = Sort[FileNames["A*.wl", FileNameJoin[{$dataDir, "A000"}]]];
$dataFiles = Select[$dataFiles, StringMatchQ[FileNameTake[#], "A" ~~ DigitCharacter .. ~~ ".wl"]&];
$dataFiles = Take[$dataFiles, UpTo[$maxSeq]];

Print["  Loading ", Length[$dataFiles], " files..."];

$seqData = Association@Table[
  Module[{data},
    data = Quiet[Get[file]];
    If[AssociationQ[data], data["ID"] -> data, Nothing]
  ],
  {file, $dataFiles}
];

Print["  Loaded ", Length[$seqData], " sequences"];

(* ===== Build report data ===== *)

$reportRows = KeyValueMap[
  Function[{id, data},
    <|
      "ID" -> id,
      "Name" -> StringTake[data["Name"], UpTo[60]],
      "Terms" -> Length[data["Sequence"]],
      "HasWLCode" -> (data["MathematicaCode"] =!= {} && ListQ[data["MathematicaCode"]]),
      "WLCodeBlocks" -> If[ListQ[data["MathematicaCode"]], Length[data["MathematicaCode"]], 0],
      "HasFormattedCode" -> (!MissingQ[Lookup[data, "FormattedWLCode", Missing[]]]),
      "HasPureFunction" -> (!MissingQ[Lookup[data, "PureFunction", Missing[]]]),
      "PureFunction" -> Lookup[data, "PureFunction", Missing["NotAvailable"]],
      "HasLLMComment" -> KeyExistsQ[data, "LLMComment"],
      "LLMComment" -> Lookup[data, "LLMComment", ""],
      "Keywords" -> data["Keywords"],
      "OtherLangs" -> If[AssociationQ[data["OtherCode"]], Length[data["OtherCode"]], 0],
      "HasPARI" -> If[AssociationQ[data["OtherCode"]], KeyExistsQ[data["OtherCode"], "PARI"], False],
      "Offset" -> data["Offset"]
    |>
  ],
  $seqData
];

Print["  Built ", Length[$reportRows], " report rows"];

(* ===== Summary statistics ===== *)

$total = Length[$reportRows];
$hasCode = Count[$reportRows, _?(#["HasWLCode"]&)];
$hasFmt = Count[$reportRows, _?(#["HasFormattedCode"]&)];
$hasPF = Count[$reportRows, _?(#["HasPureFunction"]&)];
$hasLLM = Count[$reportRows, _?(#["HasLLMComment"]&)];
$hasPARI = Count[$reportRows, _?(#["HasPARI"]&)];

pct[n_] := ToString[NumberForm[100. n/$total, {4,1}]] <> "%";

(* ===== Build visual report ===== *)

statusIcon[True] := Style["\[Checkmark]", Bold, Darker[Green]];
statusIcon[False] := Style["\[Cross]", Gray];

summaryGrid = Grid[{
  {Style["OEIS Enrichment Status Report", Bold, 18, FontFamily -> "Helvetica"], SpanFromLeft},
  {Style["Generated: " <> DateString[], Gray, 10], SpanFromLeft},
  {"", ""},
  {Style["Summary", Bold, 14], SpanFromLeft},
  {"Total sequences:", Style[ToString[$total], Bold]},
  {"Has Mathematica code:", Style[ToString[$hasCode] <> " (" <> pct[$hasCode] <> ")", Bold]},
  {"Has formatted WL code:", Style[ToString[$hasFmt] <> " (" <> pct[$hasFmt] <> ")", Bold]},
  {"Has PureFunction:", Style[ToString[$hasPF] <> " (" <> pct[$hasPF] <> ")", Bold, Darker[Green]]},
  {"Has LLM comment:", Style[ToString[$hasLLM] <> " (" <> pct[$hasLLM] <> ")", Bold]},
  {"Has PARI code:", Style[ToString[$hasPARI] <> " (" <> pct[$hasPARI] <> ")", Bold]}
}, Alignment -> Left, Spacings -> {2, 1}, Frame -> None];

(* Coverage pie chart *)
coveragePie = PieChart[
  {$hasPF, $hasCode - $hasPF, $total - $hasCode},
  ChartLabels -> Placed[{
    "PureFunction (" <> ToString[$hasPF] <> ")",
    "WL Code only (" <> ToString[$hasCode - $hasPF] <> ")",
    "No WL code (" <> ToString[$total - $hasCode] <> ")"
  }, "RadialCallout"],
  ChartStyle -> {Darker[Green], RGBColor[0.3, 0.5, 0.8], GrayLevel[0.7]},
  PlotLabel -> Style["Code Coverage", Bold, 12],
  ImageSize -> 360
];

(* Sequence detail table *)
headerRow = {
  Style["ID", Bold], Style["Name", Bold], Style["Terms", Bold],
  Style["WL Code", Bold], Style["Fmt", Bold], Style["PureFunc", Bold],
  Style["LLM", Bold], Style["Langs", Bold]
};

detailRows = Table[
  Module[{r = $reportRows[[i]]},
    {
      Hyperlink[r["ID"], "https://oeis.org/" <> r["ID"]],
      Tooltip[StringTake[r["Name"], UpTo[45]], r["Name"]],
      r["Terms"],
      If[r["HasWLCode"], Style[ToString[r["WLCodeBlocks"]], Darker[Green]], Style["-", Gray]],
      statusIcon[r["HasFormattedCode"]],
      If[r["HasPureFunction"],
        Tooltip[statusIcon[True], r["PureFunction"]],
        statusIcon[False]
      ],
      If[r["HasLLMComment"],
        Tooltip[statusIcon[True], r["LLMComment"]],
        statusIcon[False]
      ],
      r["OtherLangs"]
    }
  ],
  {i, Length[$reportRows]}
];

detailGrid = Grid[
  Prepend[detailRows, headerRow],
  Alignment -> {Left, Center},
  Spacings -> {1.5, 0.8},
  Frame -> {None, None, {{1, -1}, {1, 1}} -> True},
  Background -> {None, {LightBlue, {White, GrayLevel[0.97]}}},
  ItemSize -> {{8, 30, 4, 5, 3, 5, 3, 4}, Automatic}
];

(* Pure function listing *)
pfSection = Column[{
  Style["Pure Functions", Bold, 14],
  Grid[
    Prepend[
      Select[$reportRows, #["HasPureFunction"]&] // Map[{
        Hyperlink[#["ID"], "https://oeis.org/" <> #["ID"]],
        Style[StringTake[#["Name"], UpTo[40]], Small],
        Style[#["PureFunction"], FontFamily -> "Courier", Small, Darker[Blue]]
      }&],
      {Style["ID", Bold], Style["Name", Bold], Style["PureFunction", Bold]}
    ],
    Alignment -> Left,
    Spacings -> {2, 0.7},
    Frame -> {None, None, {{1, -1}, {1, 1}} -> True},
    Background -> {None, {LightGreen, {White, GrayLevel[0.97]}}}
  ]
}];

(* Full report *)
$report = Column[{
  summaryGrid,
  "",
  coveragePie,
  "",
  Style["Sequence Details", Bold, 14],
  detailGrid,
  "",
  pfSection,
  "",
  Style["OEIS data: CC BY-SA 4.0 © OEIS Foundation", Gray, 9]
}, Spacings -> 1.5, Alignment -> Left];

(* ===== Deploy to cloud ===== *)

Print["Deploying to Wolfram Cloud..."];

$cloudObj = CloudDeploy[
  Delayed[$report],
  "OEIS/EnrichmentReport",
  Permissions -> "Public"
];

Print["\n=== Report Deployed ==="];
Print["  URL: ", $cloudObj];
Print["  Public: Yes"];
Print["  Sequences: ", $total];
Print["  With PureFunction: ", $hasPF, " (", pct[$hasPF], ")"];
