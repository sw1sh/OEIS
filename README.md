# OEIS Sequence Reproducibility

A Wolfram Language paclet that ingests the full [OEIS](https://oeis.org/) dataset and produces structured, verified, reproducible Wolfram Language code for every sequence.

## Project Structure

```
OEIS/
├── PacletInfo.wl              # Paclet manifest
├── Kernel/
│   ├── OEIS.wl                # Main package (public API)
│   └── OEISParser.wl          # .seq file parser
├── Data/                      # Per-sequence .wl files (generated)
│   └── A000/A000045.wl        # One Association per sequence
├── Scripts/
│   └── BuildData.wl           # Batch ingestion script
├── Docs/
│   └── SeqFormat.md           # OEIS internal format reference
└── vendor/
    └── oeisdata/              # Cloned from github.com/oeis/oeisdata
        └── seq/A000/A000045.seq
```

## Quick Start

```wl
(* Load the paclet *)
PacletDirectoryLoad["/Users/swish/src/OEIS"];
Needs["OEIS`"];

(* Parse a single sequence *)
data = ParseOEISSeqFile["vendor/oeisdata/seq/A000/A000045.seq"]
data["Name"]       (* "Fibonacci numbers: F(n) = F(n-1) + F(n-2)..." *)
data["Sequence"]   (* {0, 1, 1, 2, 3, 5, 8, 13, 21, 34, ...} *)
data["MathematicaCode"]  (* List of WL code strings *)
```

## Data Sources

| Source | URL | Content |
|--------|-----|---------|
| oeisdata | [github.com/oeis/oeisdata](https://github.com/oeis/oeisdata) | 393k `.seq` files in OEIS internal format |
| stripped.gz | [oeis.org/stripped.gz](https://oeis.org/stripped.gz) | Sequence terms only |
| names.gz | [oeis.org/names.gz](https://oeis.org/names.gz) | Sequence names only |
| OEISSequenceData | [WFR](https://resources.wolframcloud.com/FunctionRepository/resources/OEISSequenceData) | Live API access per sequence |

## License

OEIS data: [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) (© OEIS Foundation)
