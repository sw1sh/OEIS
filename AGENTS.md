# Wolfram Language OEIS sequence reproducibility project

## Plan

- Git init
- Fetch OEIS full data from the official public source (probably https://github.com/oeis/oeisdata)
- Create a paclet with potential missing functions to implement used in other languages like PARI, Maple, etc.
- For each sequence, create an EntityStore entry in a separate file with A053002.wl, A053003.wl, etc. under data/ folder
- Each entry should have the same information as the raw dataset in a structured way, together with the Wolfram Language code to generate the sequence in multiple formats (Table, memoized definition, LinearRecurrence, etc.)
- If data already nicely structured, prefill the data programmatically first
- If sequence already has Wolfram Language definitions, include them with metadata and classify under appropriate definition format
- Entry should have pure function definition
- Use every availble resource available to you to make the prcess easier

This is a first iteration of the plan, refine it as we go.
