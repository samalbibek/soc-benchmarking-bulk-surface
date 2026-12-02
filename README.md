# Data for: Spin-orbit coupling from Gaussian pseudopotentials for bulk crystals, topological surfaces and moiré superlattices

**Authors:** Bibek Samal, Jan Wilhelm

This repository contains the input and output files of all DFT+SOC
calculations shown in the figures of the paper *"Spin-orbit coupling from
Gaussian pseudopotentials for bulk crystals, topological surfaces and moiré
superlattices"*. Each top-level folder corresponds to one
figure of the main text (`fig1`–`fig3`) or of the Supplementary Information
(`figS1`–`figS8`).

<!-- TODO: add arXiv link and DOI once available -->

## Large files are compressed

All files are stored exactly as produced by the codes, except that the
**63 files larger than 5 MB are stored compressed** as `<filename>.xz` in
their original location (mainly band-structure outputs such as
`bandstructure_SCF_and_G0W0_plus_SOC`, `band.bs`, `band100*.out`,
`mote2.bands`, and some `aims.out` / `cp2k.out` logs).

Note: `bandstructure_SCF_and_G0W0_plus_SOC` is the file name CP2K uses by
default; in this work these files contain **DFT+SOC** band structures (no GW).

To restore all of them at once (needs `xz`, available on most Linux/macOS systems):

```bash
./decompress_all.sh
```

This decompresses every `.xz` file next to itself and verifies the result
against `SHA256SUMS`, which contains the checksums of the original files.
A single file can be restored with `xz -dk <filename>.xz`.

## Contents

| Folder | Contents |
|---|---|
| `fig1/` | Elements, alkali halides and semiconductors: CP2K (`cp2k/`) and ABINIT (`abinit/`) |
| `fig2/` | Bi₂Te₃: (a) CP2K basis-set comparison, (b) CP2K vs. ABINIT |
| `fig3/` | Twisted MoTe₂: panels b–g, CP2K (DZVP, TZV2P) and FHI-aims |
| `figS1/` | Elements, alkali halides and semiconductors (one subfolder per material) |
| `figS2/` | Alkali halides |
| `figS3/` | Elements |
| `figS4/` | Semiconductors |
| `figS5/` | Bi/Te pseudopotential and cutoff (`ecut*`) tests |
| `figS6/` | Twisted MoTe₂: SOC treatment, (a) full SOC, (b) SOC energy windows |
| `figS7/` | Twisted MoTe₂ without SOC: CP2K, FHI-aims and SIESTA comparison |
| `figS8/` | Twisted MoTe₂ without SOC: pseudopotential/basis comparison |

For the twisted MoTe₂ calculations (`fig3`, `figS6`–`figS8`), folder names
follow `<panel>_<twist angle in degrees>_<soc|nosoc>`, e.g.
`fig3/d_3.89_soc` is panel (d), twist angle 3.89°, with spin–orbit coupling.
Structures are given in the `mote2.xyz` files.

Some calculations appear in more than one figure; the corresponding files are
included in each figure folder.

## Codes

Calculations were performed with CP2K, ABINIT, FHI-aims and SIESTA.
Input files are included alongside the outputs in each calculation folder,
together with the pseudopotentials used.
