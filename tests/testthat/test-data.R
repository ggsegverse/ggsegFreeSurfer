cortical_names <- c("dkt", "destrieux")

for (nm in cortical_names) {
  atlas <- do.call(nm, list())

  describe(paste(nm, "atlas"), {
    it("is a ggseg_atlas", {
      expect_s3_class(atlas, "ggseg_atlas")
      expect_s3_class(atlas, "cortical_atlas")
    })

    it("is valid", {
      expect_true(ggseg.formats::is_ggseg_atlas(atlas))
    })

    it("has brain_polygons 2D geometry", {
      expect_true(ggseg.formats::is_atlas_polygon(atlas))
    })

    it("has a named palette", {
      pal <- ggseg.formats::atlas_palette(atlas)
      expect_type(pal, "character")
      expect_named(pal)
    })

    it("exposes vertices via atlas_vertices", {
      verts <- ggseg.formats::atlas_vertices(atlas)
      expect_s3_class(verts, "ggseg_vertices")
    })

    it("renders with ggseg", {
      skip_if_not_installed("ggseg")
      skip_if_not_installed("vdiffr")
      vdiffr::expect_doppelganger(
        paste0(nm, "-2d"),
        ggseg::brain_test_plot(atlas)
      )
    })

    it("renders with ggseg3d", {
      skip_if_not_installed("ggseg3d")
      skip_if_not_installed("ggseg.meshes")
      p <- ggseg3d::ggseg3d(atlas = atlas)
      expect_s3_class(
        p,
        c("plotly", "htmlwidget")
      )
    })
  })
}

subcortical_names <- c(
  "hcpa",
  "thalamus",
  "hippoamyg",
  "brainstem",
  "hypothalamus"
)

for (nm in subcortical_names) {
  atlas <- do.call(nm, list())

  describe(paste(nm, "atlas"), {
    it("is a ggseg_atlas", {
      expect_s3_class(atlas, "ggseg_atlas")
      expect_s3_class(atlas, "subcortical_atlas")
    })

    it("is valid", {
      expect_true(ggseg.formats::is_ggseg_atlas(atlas))
    })

    it("has brain_polygons 2D geometry", {
      expect_true(ggseg.formats::is_atlas_polygon(atlas))
    })

    it("has a named palette", {
      pal <- ggseg.formats::atlas_palette(atlas)
      expect_type(pal, "character")
      expect_named(pal)
    })

    it("exposes meshes via atlas_meshes", {
      meshes <- ggseg.formats::atlas_meshes(atlas)
      expect_s3_class(meshes, "ggseg_meshes")
    })

    it("renders with ggseg3d", {
      skip_if_not_installed("ggseg3d")
      skip_if_not_installed("ggseg.meshes")
      p <- ggseg3d::ggseg3d(atlas = atlas)
      expect_s3_class(
        p,
        c("plotly", "htmlwidget")
      )
    })
  })
}

schematic_names <- c(
  "amygdala_schematic",
  "hippocampus_schematic",
  "thalamus_schematic"
)

for (nm in schematic_names) {
  atlas <- do.call(nm, list())

  describe(paste(nm, "atlas"), {
    it("is a valid subcortical ggseg_atlas", {
      expect_s3_class(atlas, "subcortical_atlas")
      expect_true(ggseg.formats::is_ggseg_atlas(atlas))
    })

    it("has brain_polygons 2D geometry and no meshes", {
      expect_true(ggseg.formats::is_atlas_polygon(atlas))
      expect_error(ggseg.formats::atlas_meshes(atlas), "does not contain")
    })

    it("draws every labelled region once per hemisphere", {
      core <- ggseg.formats::atlas_core(atlas)
      expect_setequal(ggseg.formats::atlas_undrawn(atlas), character())
      expect_identical(
        sum(core$hemi == "left"),
        sum(core$hemi == "right")
      )
    })

    it("has a colour for every label", {
      pal <- ggseg.formats::atlas_palette(atlas)
      expect_setequal(names(pal), ggseg.formats::atlas_labels(atlas))
    })

    it("has regions that do not overlap", {
      skip_if_not_installed("sf")
      geom <- ggseg.formats::atlas_sf(atlas)
      expect_equal(
        sum(sf::st_area(geom)),
        sf::st_area(sf::st_union(geom)),
        tolerance = 1e-6
      )
    })

    it("renders with ggseg", {
      skip_if_not_installed("ggseg")
      skip_if_not_installed("vdiffr")
      vdiffr::expect_doppelganger(
        paste0(nm, "-2d"),
        ggseg::brain_test_plot(atlas)
      )
    })
  })
}

describe("schematic labels", {
  it("reuse hippoamyg() labels for the amygdala nuclei", {
    expect_in(
      ggseg.formats::atlas_labels(amygdala_schematic()),
      ggseg.formats::atlas_labels(hippoamyg())
    )
  })

  it("reuse thalamus() labels for every nucleus but the pulvinar", {
    labels <- ggseg.formats::atlas_labels(thalamus_schematic())
    expect_in(
      setdiff(labels, c("Left-Pulvinar", "Right-Pulvinar")),
      ggseg.formats::atlas_labels(thalamus())
    )
  })
})
