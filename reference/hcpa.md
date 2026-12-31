# Anterior/Posterior Hippocampus Atlas

Atlas of the hippocampus split into an anterior (head) and a posterior
(body and tail) part per hemisphere, after the common HCP-style
long-axis subdivision. The boundary is the midpoint of each
hippocampus's own anterior-posterior extent in the FreeSurfer `aseg`.
Built from the `fsaverage5` aseg, so slice views show the hippocampus
inside cerebral cortex and white matter (rendered grey as anatomical
context).

## Usage

``` r
hcpa()
```

## Value

A
[ggseg.formats::ggseg_atlas](https://ggsegverse.github.io/ggseg.formats/reference/ggseg_atlas.html)
object (subcortical).

## See also

Other ggseg_atlases:
[`brainstem()`](https://ggsegverse.github.io/ggsegFreeSurfer/reference/brainstem.md),
[`destrieux()`](https://ggsegverse.github.io/ggsegFreeSurfer/reference/destrieux.md),
[`dkt()`](https://ggsegverse.github.io/ggsegFreeSurfer/reference/dkt.md),
[`hippoamyg()`](https://ggsegverse.github.io/ggsegFreeSurfer/reference/hippoamyg.md),
[`hypothalamus()`](https://ggsegverse.github.io/ggsegFreeSurfer/reference/hypothalamus.md),
[`thalamus()`](https://ggsegverse.github.io/ggsegFreeSurfer/reference/thalamus.md)

Other subcortical_atlases:
[`brainstem()`](https://ggsegverse.github.io/ggsegFreeSurfer/reference/brainstem.md),
[`hippoamyg()`](https://ggsegverse.github.io/ggsegFreeSurfer/reference/hippoamyg.md),
[`hypothalamus()`](https://ggsegverse.github.io/ggsegFreeSurfer/reference/hypothalamus.md),
[`thalamus()`](https://ggsegverse.github.io/ggsegFreeSurfer/reference/thalamus.md)

Other freesurfer_atlases:
[`brainstem()`](https://ggsegverse.github.io/ggsegFreeSurfer/reference/brainstem.md),
[`destrieux()`](https://ggsegverse.github.io/ggsegFreeSurfer/reference/destrieux.md),
[`dkt()`](https://ggsegverse.github.io/ggsegFreeSurfer/reference/dkt.md),
[`hippoamyg()`](https://ggsegverse.github.io/ggsegFreeSurfer/reference/hippoamyg.md),
[`hypothalamus()`](https://ggsegverse.github.io/ggsegFreeSurfer/reference/hypothalamus.md),
[`thalamus()`](https://ggsegverse.github.io/ggsegFreeSurfer/reference/thalamus.md)

## Examples

``` r
hcpa()
#> 
#> ── hcpa ggseg atlas ────────────────────────────────────────────────────────────
#> Type: subcortical
#> Regions: 2
#> Hemispheres: left, right
#> Views: axial_1
#> Palette: ✔
#> Rendering: ✔ ggseg
#> ✔ ggseg3d (meshes)
#> ────────────────────────────────────────────────────────────────────────────────
#>    hemi           region                  label          display
#> 1  left  hippocampus ant   Left-Hippocampus-ant  Hippocampus Ant
#> 2  left hippocampus post  Left-Hippocampus-post Hippocampus Post
#> 3 right  hippocampus ant  Right-Hippocampus-ant  Hippocampus Ant
#> 4 right hippocampus post Right-Hippocampus-post Hippocampus Post
```
