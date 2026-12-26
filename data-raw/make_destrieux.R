# Destrieux (aparc.a2009s) cortical atlas from FreeSurfer's fsaverage5
# annotation. The object shipped before this script existed; rebuilding it
# here puts it on the same pipeline as the other atlases in the package.
library(ggseg.extra)
library(ggseg.formats)

fs_home <- Sys.getenv("FREESURFER_HOME", "/Applications/freesurfer/7.4.1")
Sys.setenv(FREESURFER_HOME = fs_home)

annot_files <- file.path(
  fs_home,
  "subjects",
  "fsaverage5",
  "label",
  c("lh.aparc.a2009s.annot", "rh.aparc.a2009s.annot")
)
stopifnot(
  "fsaverage5 aparc.a2009s annots not found" = all(file.exists(annot_files))
)

destrieux <- create_cortical_from_annotation(
  input_annot = annot_files,
  atlas_name = "destrieux",
  output_dir = "data-raw",
  skip_existing = TRUE,
  cleanup = FALSE
) |>
  atlas_region_contextual("unknown|Medial_wall", "label") |>
  atlas_polish(keep = 0.4, pattern = context_pattern) |>
  atlas_polish(keep = 0.1, exclude = context_pattern)

print(destrieux)
plot(destrieux)

sysdata_path <- here::here("R", "sysdata.rda")
sysdata_env <- new.env(parent = emptyenv())
if (file.exists(sysdata_path)) {
  load(sysdata_path, envir = sysdata_env)
}
sysdata_env$.destrieux <- destrieux
save(
  list = ls(sysdata_env, all.names = TRUE),
  envir = sysdata_env,
  file = sysdata_path,
  compress = "xz"
)
cli::cli_alert_success("destrieux: {length(atlas_labels(destrieux))} regions")
