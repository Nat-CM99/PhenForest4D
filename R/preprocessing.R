preprocess_point_cloud <- function(ctg, out, ground_filter, res) {
  d <- setNames(file.path(out, c("temp", "LAS_ground", "dtm", "dsm", "chm", "LAS_norm")), c("temp", "ground", "dtm", "dsm", "chm", "norm"))
  for (x in d) dir.create(x, recursive = TRUE, showWarnings = FALSE)
  message("Ground classification (CSF)")
  opt_output_files(ctg) <- file.path(d["ground"], "{*}_ground")
  ctg <- classify_ground(ctg, ground_filter)
  message("DSM")
  opt_output_files(ctg) <- file.path(d["dsm"], "{*}_dsm")
  rasterize_canopy(ctg, res = res, algorithm = p2r(na.fill = tin()))
  message("DTM")
  opt_output_files(ctg) <- file.path(d["dtm"], "{*}_dtm")
  rasterize_terrain(ctg, res = res, algorithm = tin())
  message("Height normalization and CHM")
  opt_output_files(ctg) <- file.path(d["norm"], "{*}_norm")
  ctg <- normalize_height(ctg, tin())
  ctg_norm <- ctg
  opt_output_files(ctg) <- file.path(d["chm"], "{*}_chm")
  rasterize_canopy(ctg, res = res, algorithm = p2r(na.fill = tin()))
  mosaic <- function(x) {
    f <- list.files(d[x], pattern = "\\.tif$", full.names = TRUE)
    if (!length(f)) return(NA)
    r <- terra::merge(terra::sprc(lapply(f, terra::rast)))
    terra::writeRaster(r, file.path(out, paste0("mosaic_", x, ".tif")), overwrite = TRUE)
    r
  }
  c(list(ctg_norm = ctg_norm), sapply(c("dsm", "dtm", "chm"), mosaic, simplify = FALSE))
}

crop_raster_stats <- function(files, aoi, out, prefix) {
  dir.create(out, recursive = TRUE, showWarnings = FALSE)
  do.call(rbind, lapply(files, function(f) {
    r <- terra::rast(f); terra::crs(r) <- terra::crs(aoi)
    r <- terra::mask(terra::crop(r, terra::ext(aoi)), aoi)
    plot(r, main = basename(f))
    terra::writeRaster(r, file.path(out, paste0(prefix, "_crop_", basename(f))), overwrite = TRUE)
    v <- terra::values(r, na.rm = TRUE)
    data.frame(file = basename(f), min = min(v), max = max(v), mean = mean(v), median = median(v), sd = sd(v))
  }))
}
