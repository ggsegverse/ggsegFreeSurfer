# Schematic amygdala, hippocampus and thalamus atlases from the SubPlots
# templates (Ballerini et al., CC BY 4.0). See data-raw/subplots/README.md.

library(ggseg.formats)

sysdata_path <- here::here("R/sysdata.rda")
load(sysdata_path)

source_dir <- here::here("data-raw/subplots")
lut <- ggseg.extra::read_lut(
  file.path(Sys.getenv("FREESURFER_HOME"), "FreeSurferColorLUT.txt")
)
lut_colour <- function(name) {
  rows <- lut[match(name, lut$label), ]
  grDevices::rgb(rows$R, rows$G, rows$B, maxColorValue = 255)
}

# The templates are .npz archives of .npy float64 arrays. Reading them here
# keeps the build free of Python.
read_npy_matrix <- function(path) {
  con <- file(path, "rb")
  on.exit(close(con))
  magic <- readBin(con, "raw", 6L)
  stopifnot(identical(rawToChar(magic[-1]), "NUMPY"))
  major <- readBin(con, "integer", 1L, size = 1L)
  readBin(con, "integer", 1L, size = 1L)
  header_len <- readBin(
    con,
    "integer",
    1L,
    size = if (major == 1L) 2L else 4L,
    signed = major != 1L,
    endian = "little"
  )
  header <- rawToChar(readBin(con, "raw", header_len))
  stopifnot(
    grepl("'descr': '<f8'", header, fixed = TRUE),
    grepl("'fortran_order': False", header, fixed = TRUE)
  )
  shape_text <- sub(".*'shape': \\(([0-9, ]+)\\).*", "\\1", header)
  shape <- as.integer(strsplit(shape_text, ",\\s*")[[1]])
  values <- readBin(con, "double", prod(shape), size = 8L, endian = "little")
  matrix(values, ncol = shape[2], byrow = TRUE)
}

read_template <- function(structure, hemi) {
  npz <- file.path(
    source_dir,
    sprintf("signature_%s_%s_norm.npz", structure, hemi)
  )
  exdir <- withr::local_tempdir()
  utils::unzip(npz, exdir = exdir)
  arrays <- list.files(exdir, pattern = "_xy\\.npy$", full.names = TRUE)
  rings <- lapply(arrays, function(path) {
    xy <- read_npy_matrix(path)
    ring <- sf::st_polygon(list(rbind(xy, xy[1, ])))
    sf::st_make_valid(sf::st_simplify(ring, dTolerance = 5e-4))
  })
  names(rings) <- sub("_xy\\.npy$", "", basename(arrays))
  rings
}

# Rings are simplified before painting, so the shared edges painting derives
# stay exact. SubPlots paints regions in a fixed order, each over the ones before it,
# clipped to the outline. Differencing reproduces that as disjoint polygons.
paint_regions <- function(rings, order) {
  missing <- setdiff(order, names(rings))
  if (length(missing)) {
    cli::cli_abort("Template lacks regions {.val {missing}}.")
  }
  outline <- rings$outline
  clipped <- lapply(rings[order], sf::st_intersection, outline)
  visible <- lapply(seq_along(order), function(i) {
    above <- clipped[-seq_len(i)]
    if (!length(above)) {
      return(clipped[[i]])
    }
    sf::st_difference(clipped[[i]], sf::st_union(sf::st_sfc(above)))
  })
  names(visible) <- order
  visible
}

build_schematic <- function(structure, regions, name, x_gap = 1.15) {
  hemi_rows <- lapply(c(left = "lh", right = "rh"), function(hemi) {
    painted <- paint_regions(read_template(structure, hemi), regions$key)
    shift <- if (hemi == "lh") 0 else x_gap
    geometry <- lapply(painted, function(g) (g + c(shift, 0)) * 100)
    hemi_word <- if (hemi == "lh") "Left" else "Right"
    sf::st_sf(
      label = paste(hemi_word, regions$label, sep = "-"),
      view = "schematic",
      geometry = sf::st_sfc(geometry)
    )
  })
  geom <- do.call(rbind, hemi_rows)

  undrawn <- geom$label[sf::st_is_empty(geom) | sf::st_area(geom) <= 0]
  if (length(undrawn)) {
    cli::cli_abort("Painting hid {.val {undrawn}} entirely.")
  }

  core <- data.frame(
    hemi = rep(c("left", "right"), each = nrow(regions)),
    region = rep(regions$region, 2L),
    label = geom$label,
    display = rep(regions$display, 2L)
  )
  palette <- stats::setNames(rep(regions$colour, 2L), core$label)

  atlas <- ggseg_atlas(
    atlas = name,
    type = "subcortical",
    core = core,
    data = ggseg_data_subcortical(geom = geom),
    palette = palette
  )
  as_polygon_atlas(atlas)
}

hippoamyg_core <- atlas_core(.hippoamyg)
hippoamyg_palette <- atlas_palette(.hippoamyg)
thalamus_core <- atlas_core(.thalamus)
thalamus_palette <- atlas_palette(.thalamus)

from_existing <- function(keys, labels, core, palette) {
  left <- paste0("Left-", labels)
  rows <- core[match(left, core$label), ]
  stopifnot(!anyNA(rows$label))
  data.frame(
    key = keys,
    label = labels,
    region = rows$region,
    display = rows$display,
    colour = unname(palette[left])
  )
}

amygdala_regions <- from_existing(
  keys = c(
    "lateral",
    "basal",
    "accessory_basal",
    "paralaminar",
    "central",
    "medial",
    "cortical",
    "anterior_amygdaloid",
    "corticoamygdaloid"
  ),
  labels = c(
    "Lateral-nucleus",
    "Basal-nucleus",
    "Accessory-Basal-nucleus",
    "Paralaminar-nucleus",
    "Central-nucleus",
    "Medial-nucleus",
    "Cortical-nucleus",
    "Anterior-amygdaloid-area-AAA",
    "Corticoamygdaloid-transitio"
  ),
  core = hippoamyg_core,
  palette = hippoamyg_palette
)

# FreeSurfer reports whole subfields in its volume tables, so the labels use
# the LUT's whole-subfield names, not hippoamyg()'s head/body split.
hippocampus_regions <- data.frame(
  key = c(
    "ca1",
    "ca2ca3",
    "ca4",
    "dg",
    "ml",
    "fissure",
    "subiculum",
    "fimbria",
    "tail"
  ),
  label = c(
    "CA1",
    "CA3",
    "CA4",
    "GC-ML-DG",
    "molecular_layer_HP",
    "hippocampal_fissure",
    "subicular-complex",
    "fimbria",
    "HP_tail"
  ),
  region = c(
    "ca1",
    "ca3",
    "ca4",
    "gc ml dg",
    "molecular layer hp",
    "hippocampal fissure",
    "subicular complex",
    "fimbria",
    "hp tail"
  ),
  display = c(
    "CA1",
    "CA3",
    "CA4",
    "GC ML DG",
    "Molecular Layer HP",
    "Hippocampal Fissure",
    "Subicular Complex",
    "Fimbria",
    "HP Tail"
  ),
  colour = lut_colour(c(
    "CA1",
    "CA3",
    "CA4",
    "GC-DG",
    "molecular_layer_HP",
    "hippocampal_fissure",
    "subiculum",
    "fimbria",
    "HP_tail"
  ))
)
stopifnot(!anyNA(hippocampus_regions$colour))

thalamus_keys <- c(
  "av",
  "va",
  "cem",
  "vla",
  "cm",
  "pf",
  "mdl",
  "cl",
  "ld",
  "lp",
  "vlp",
  "vpl",
  "mdm"
)
thalamus_regions <- rbind(
  from_existing(
    keys = thalamus_keys,
    labels = c(
      "AV",
      "VA",
      "CeM",
      "VLa",
      "CM",
      "Pf",
      "MDl",
      "CL",
      "LD",
      "LP",
      "VLp",
      "VPL",
      "MDm"
    ),
    core = thalamus_core,
    palette = thalamus_palette
  ),
  data.frame(
    key = "pulvinar",
    label = "Pulvinar",
    region = "pulvinar",
    display = "Pulvinar",
    colour = lut_colour("Thalamus-pulvinar")
  )
)
stopifnot(!anyNA(thalamus_regions$colour))

.amygdala_schematic <- build_schematic(
  "amy",
  amygdala_regions,
  "amygdala_schematic"
)
.hippocampus_schematic <- build_schematic(
  "hippo",
  hippocampus_regions,
  "hippocampus_schematic"
)
.thalamus_schematic <- build_schematic(
  "thal",
  thalamus_regions,
  "thalamus_schematic"
)

usethis::use_data(
  .dkt,
  .destrieux,
  .hcpa,
  .thalamus,
  .hippoamyg,
  .brainstem,
  .hypothalamus,
  .amygdala_schematic,
  .hippocampus_schematic,
  .thalamus_schematic,
  overwrite = TRUE,
  compress = "xz",
  internal = TRUE
)
