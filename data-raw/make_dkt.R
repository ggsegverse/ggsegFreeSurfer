# FreeSurfer ships no DKT annotation for fsaverage5, only the DKT40 classifier,
# so label the sphere with it as recon-all would.
library(ggseg.extra)
library(ggseg.formats)

fs_home <- Sys.getenv("FREESURFER_HOME", "/Applications/freesurfer/7.4.1")
Sys.setenv(FREESURFER_HOME = fs_home)
subjects_dir <- file.path(fs_home, "subjects")
annot_dir <- here::here("data-raw", "dkt")
dir.create(annot_dir, showWarnings = FALSE, recursive = TRUE)

label_hemisphere <- function(hemi) {
  out <- file.path(annot_dir, sprintf("%s.aparc.DKTatlas.annot", hemi))
  if (file.exists(out)) {
    return(out)
  }
  status <- withr::with_envvar(
    c(SUBJECTS_DIR = subjects_dir),
    system2(
      file.path(fs_home, "bin", "mris_ca_label"),
      c(
        "-l",
        file.path(
          subjects_dir,
          "fsaverage5",
          "label",
          paste0(hemi, ".cortex.label")
        ),
        "fsaverage5",
        hemi,
        "sphere.reg",
        file.path(fs_home, "average", paste0(hemi, ".DKTatlas40.gcs")),
        out
      ),
      stdout = FALSE,
      stderr = FALSE
    )
  )
  if (status != 0 || !file.exists(out)) {
    cli::cli_abort("mris_ca_label failed for {hemi}; is FreeSurfer installed?")
  }
  out
}

annot_files <- vapply(c("lh", "rh"), label_hemisphere, character(1))

dkt <- create_cortical_from_annotation(
  input_annot = annot_files,
  atlas_name = "dkt",
  output_dir = "data-raw",
  skip_existing = TRUE,
  cleanup = FALSE
) |>
  atlas_polish(keep = 0.4, pattern = context_pattern) |>
  atlas_polish(keep = 0.1, exclude = context_pattern)

print(dkt)
plot(dkt)

sysdata_path <- here::here("R", "sysdata.rda")
sysdata_env <- new.env(parent = emptyenv())
if (file.exists(sysdata_path)) {
  load(sysdata_path, envir = sysdata_env)
}
sysdata_env$.dkt <- dkt
save(
  list = ls(sysdata_env, all.names = TRUE),
  envir = sysdata_env,
  file = sysdata_path,
  compress = "xz"
)
cli::cli_alert_success("dkt: {length(atlas_labels(dkt))} regions")
