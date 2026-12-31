# Changelog

## ggsegFreeSurfer 2.0.2

- The package describes itself as part of the ggsegverse

## ggsegFreeSurfer 2.0.1

- `region` drops the tokens that name no structure – a hemisphere left
  inside the name, and generic filler like `region`, `parcel` and
  `7networks`. Where the hemisphere was in the name, `region` now groups
  the two sides instead of splitting them
- Auto-derived `display` names are readable: separators become spaces
  and the result is title-cased. Acronyms and designations keep the
  source’s own casing, and a curated `display` is untouched
- `label` is unchanged, so anything keyed on it – as it should be – is
  unaffected

## ggsegFreeSurfer 2.0.0

- All atlases are rebuilt with the current ggseg.extra pipeline as S7
  `ggseg_atlas` objects; `$` access no longer works, use the
  ggseg.formats accessors. `region` follows the label/region/display
  contract and `display` keeps the FreeSurfer spelling. Requires
  ggseg.formats \>= 0.0.4.9073
- [`dkt()`](https://ggsegverse.github.io/ggsegFreeSurfer/reference/dkt.md)
  is built by labelling `fsaverage5` with FreeSurfer’s DKT40 classifier
  (`data-raw/make_dkt.R`);
  [`destrieux()`](https://ggsegverse.github.io/ggsegFreeSurfer/reference/destrieux.md)
  has its own build script
- The cortical atlases are polished with the two-pass `atlas_polish()`
  recipe, so they are smaller
- Added
  [`thalamus()`](https://ggsegverse.github.io/ggsegFreeSurfer/reference/thalamus.md),
  a subcortical atlas of the 26 thalamic nuclei per hemisphere (Iglesias
  et al. 2018)
- Added
  [`hippoamyg()`](https://ggsegverse.github.io/ggsegFreeSurfer/reference/hippoamyg.md),
  a subcortical atlas of the hippocampal subfields (Iglesias et
  al. 2015) and amygdala nuclei (Saygin et al. 2017)
- Added
  [`brainstem()`](https://ggsegverse.github.io/ggsegFreeSurfer/reference/brainstem.md),
  a subcortical atlas of the four brainstem substructures: midbrain,
  pons, medulla and superior cerebellar peduncle (Iglesias et al. 2015)
- Added
  [`hypothalamus()`](https://ggsegverse.github.io/ggsegFreeSurfer/reference/hypothalamus.md),
  a subcortical atlas of the five hypothalamic subunits per hemisphere
  (Billot et al. 2020)
- [`hcpa()`](https://ggsegverse.github.io/ggsegFreeSurfer/reference/hcpa.md)
  is now a focused anterior/posterior hippocampus atlas with 2D slice
  geometry (left/right × anterior/posterior), regenerated from the
  `fsaverage5` aseg. It previously carried only 3D meshes and could not
  be [`plot()`](https://rdrr.io/r/graphics/plot.default.html)ted
- The new atlases ship directly in the sf-optional `brain_polygons`
  format introduced in 1.0.1, so they render without `sf`
- Subcortical 2D layouts trimmed to their most informative slices
  (`brainstem` to 3 views, `hcpa` to 2, `hypothalamus` to 4) and the
  grey anatomical context geometry simplified, for clearer plots and
  smaller bundled data

## ggsegFreeSurfer 1.0.1

- Atlas 2D geometry migrated to the sf-optional `brain_polygons` format
  (`ggseg.formats` 0.0.3). The atlases now render without `sf` and its
  GDAL/GEOS/PROJ system libraries, enabling wasm and air-gapped
  installs. Plots are unchanged.

## ggsegFreeSurfer 1.0.0

- Initial release bundling FreeSurfer atlases from `ggsegDKT`,
  `ggsegDestrieux`, and `ggsegDefaultExtra`
- Includes
  [`dkt()`](https://ggsegverse.github.io/ggsegFreeSurfer/reference/dkt.md),
  [`destrieux()`](https://ggsegverse.github.io/ggsegFreeSurfer/reference/destrieux.md),
  and
  [`hcpa()`](https://ggsegverse.github.io/ggsegFreeSurfer/reference/hcpa.md)
  atlas accessors
- `dkextra()` has been removed
