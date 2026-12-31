# SubPlots templates

Source of `amygdala_schematic()`, `hippocampus_schematic()` and
`thalamus_schematic()`, built by `data-raw/make_schematics.R`.

The `signature_*_norm.npz` files are copied unchanged from
`subplots/data/templates/signature/` in
<https://github.com/aliceballerini/SubPlots-Toolbox>
at commit `7cc794b7a77e330e1d43ebdc6a8899996a8edc0e` (2026-12-28).
They are original drawings by Alice Ballerini,
licensed under CC BY 4.0 (see `LICENSE` in this folder),
separately from the SubPlots code (BSD 3-Clause).

Changes made for ggsegverse:
the rings are simplified,
regions are painted in SubPlots' order and clipped to the outline
so they become disjoint polygons,
the two hemispheres are placed side by side,
and the regions are relabelled to FreeSurfer's names.
