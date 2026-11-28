#' Ground classification, DTM, DSM, height normalization and CHM
#'
#' The output subfolders are emptied before each run, since lidR does not overwrite existing rasters.
#' @param ctg LAScatalog of the raw (retiled) point cloud.
#' @param out Output folder; receives `LAS_ground/`, `dtm/`, `dsm/`, `chm/`, `LAS_norm/` and the mosaics `mosaic_<dsm|dtm|chm>.tif`.
#' @param ground_filter lidR ground classification algorithm (e.g. `csf(class_threshold = 0.1)`).
#' @param res Raster resolution (m).
#' @return List with the normalized catalog (`ctg_norm`) and the DSM, DTM and CHM mosaics (SpatRaster).
preprocess_point_cloud <- function(ctg, out, ground_filter, res) {
  d <- setNames(file.path(out, c("LAS_ground", "dtm", "dsm", "chm", "LAS_norm")), c("ground", "dtm", "dsm", "chm", "norm"))
  for (x in d) { unlink(x, recursive = TRUE); dir.create(x, recursive = TRUE) }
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

#' Crop rasters to the area of interest and summarize their values
#' @param files Raster files.
#' @param aoi SpatVector polygon of the area of interest; its CRS is assigned to the rasters (both must share the same coordinates).
#' @param out Output folder for the cropped rasters.
#' @param prefix Prefix of the output file names (`<prefix>_crop_<file>`).
#' @return data.frame with min, max, mean, median and standard deviation of each raster.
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
