BeginPackage["OEIS`"];

(* Public symbols *)
ParseOEISSeqFile::usage = "ParseOEISSeqFile[file] parses an OEIS .seq file into a structured Association.";
OEISData::usage = "OEISData[id] returns the parsed data Association for the given A-number.";
OEISBuildData::usage = "OEISBuildData[seqDir, outDir] batch-parses .seq files and writes per-sequence .wl data files.";
OEISVerify::usage = "OEISVerify[id] runs verification checks on the WL code for the given sequence.";
OEISVerifyAll::usage = "OEISVerifyAll[dir] runs verification on all processed sequences and returns a report.";

Begin["`Private`"];

(* Load subpackages *)
Get["OEIS`OEISParser`"];

End[];
EndPackage[];
