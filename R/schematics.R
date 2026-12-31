#' Schematic Amygdala Nuclei Atlas
#'
#' Hand-drawn schematic of the nine amygdala nuclei segmented by
#' FreeSurfer's `segment_subregions hippo-amygdala` (Saygin et al. 2017),
#' one per hemisphere. The drawing keeps which nuclei border which, not
#' their true shape or position, so it stays legible where the projected
#' slices of [hippoamyg()] are crowded. Labels, regions and colours are
#' those of [hippoamyg()], so the same data plots on either.
#'
#' @source Templates from SubPlots by Alice Ballerini
#'   (<https://github.com/aliceballerini/SubPlots-Toolbox>), licensed under
#'   CC BY 4.0 (<https://creativecommons.org/licenses/by/4.0/>). Converted
#'   to polygons, with the two hemispheres placed side by side.
#'
#' @references
#' Ballerini A, Sintu T, Larivière S, Vaudano AE (2026). "SubPlots: A
#' Visualization Toolbox for FreeSurfer Subregional Segmentations of the
#' Amygdala, Hippocampus, and Thalamus." \emph{bioRxiv}.
#' \doi{10.64898/2026.12.15.774116}
#'
#' Saygin ZM, Kliemann D, Iglesias JE, van der Kouwe AJW, Boyd E,
#' Reuter M, Stevens A, Van Leemput K, McKee A, Frosch MP, Fischl B,
#' Augustinack JC (2017). "High-resolution magnetic resonance imaging
#' reveals nuclei of the human amygdala: manual segmentation to automatic
#' atlas." \emph{NeuroImage}, 155:370-382.
#' \doi{10.1016/j.neuroimage.2017.04.046}
#'
#' @family ggseg_atlases
#' @family subcortical_atlases
#' @family freesurfer_atlases
#' @family schematic_atlases
#'
#' @return A [ggseg.formats::ggseg_atlas] object (subcortical) with 2D
#'   geometry only.
#' @export
#' @examples
#' amygdala_schematic()
amygdala_schematic <- function() .amygdala_schematic

#' Schematic Hippocampal Subfields Atlas
#'
#' Hand-drawn schematic of the hippocampal subfields segmented by
#' FreeSurfer's `segment_subregions hippo-amygdala` (Iglesias et al. 2015),
#' one per hemisphere. The drawing keeps which subfields border which, not
#' their true shape or position.
#'
#' The labels are FreeSurfer's whole-subfield names (`Left-CA1`,
#' `Left-GC-ML-DG`, ...), as reported in its volume tables, rather than the
#' head and body split of [hippoamyg()]. Two regions combine FreeSurfer
#' labels, so their values must be summed before plotting:
#'
#' * `CA3` is FreeSurfer's CA3 label, which already includes CA2.
#' * `subicular-complex` is subiculum, presubiculum and parasubiculum.
#'
#' HATA is not drawn.
#'
#' @source Templates from SubPlots by Alice Ballerini
#'   (<https://github.com/aliceballerini/SubPlots-Toolbox>), licensed under
#'   CC BY 4.0 (<https://creativecommons.org/licenses/by/4.0/>). Converted
#'   to polygons, with the two hemispheres placed side by side.
#'
#' @references
#' Ballerini A, Sintu T, Larivière S, Vaudano AE (2026). "SubPlots: A
#' Visualization Toolbox for FreeSurfer Subregional Segmentations of the
#' Amygdala, Hippocampus, and Thalamus." \emph{bioRxiv}.
#' \doi{10.64898/2026.12.15.774116}
#'
#' Iglesias JE, Augustinack JC, Nguyen K, Player CM, Player A, Wright M,
#' Roy N, Frosch MP, McKee AC, Wald LL, Fischl B, Van Leemput K (2015).
#' "A computational atlas of the hippocampal formation using ex vivo,
#' ultra-high resolution MRI: Application to adaptive segmentation of in
#' vivo MRI." \emph{NeuroImage}, 115:117-137.
#' \doi{10.1016/j.neuroimage.2015.04.042}
#'
#' @family ggseg_atlases
#' @family subcortical_atlases
#' @family freesurfer_atlases
#' @family schematic_atlases
#'
#' @return A [ggseg.formats::ggseg_atlas] object (subcortical) with 2D
#'   geometry only.
#' @export
#' @examples
#' hippocampus_schematic()
hippocampus_schematic <- function() .hippocampus_schematic

#' Schematic Thalamic Nuclei Atlas
#'
#' Hand-drawn schematic of 14 thalamic nuclei segmented by FreeSurfer's
#' `segment_subregions thalamus` (Iglesias et al. 2018), one per
#' hemisphere. The drawing keeps which nuclei border which, not their true
#' shape or position.
#'
#' Labels, regions and colours are those of [thalamus()], with one
#' addition: `Pulvinar` combines PuA, PuI, PuL and PuM, so their values
#' must be summed before plotting. LGN, MGN, L-Sg, MV-Re, Pc, Pt, R, VAmc
#' and VM are not drawn.
#'
#' @source Templates from SubPlots by Alice Ballerini
#'   (<https://github.com/aliceballerini/SubPlots-Toolbox>), licensed under
#'   CC BY 4.0 (<https://creativecommons.org/licenses/by/4.0/>). Converted
#'   to polygons, with the two hemispheres placed side by side.
#'
#' @references
#' Ballerini A, Sintu T, Larivière S, Vaudano AE (2026). "SubPlots: A
#' Visualization Toolbox for FreeSurfer Subregional Segmentations of the
#' Amygdala, Hippocampus, and Thalamus." \emph{bioRxiv}.
#' \doi{10.64898/2026.12.15.774116}
#'
#' Iglesias JE, Insausti R, Lerma-Usabiaga G, Bocchetta M,
#' Van Leemput K, Greve D, van der Kouwe A, Caballero-Gaudes C,
#' Paz-Alonso P (2018). "A probabilistic atlas of the human
#' thalamic nuclei combining ex vivo MRI and histology."
#' \emph{NeuroImage}, 183:314-326.
#' \doi{10.1016/j.neuroimage.2018.08.012}
#'
#' @family ggseg_atlases
#' @family subcortical_atlases
#' @family freesurfer_atlases
#' @family schematic_atlases
#'
#' @return A [ggseg.formats::ggseg_atlas] object (subcortical) with 2D
#'   geometry only.
#' @export
#' @examples
#' thalamus_schematic()
thalamus_schematic <- function() .thalamus_schematic
