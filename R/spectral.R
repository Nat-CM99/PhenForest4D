#' Read and stack single-band multispectral orthomosaics
#' @param files Named vector of band files (names: `green`, `red`, `red_edge`, `nir`).
#' @param roi SpatVector used to crop the rasters.
#' @param scale Divisor that converts digital numbers to reflectance (65535 for 16-bit data); zeros are set to NA.
read_multispectral <- function(files, roi, scale = 65535) {
  r <- rast(lapply(files, rast, lyrs = 1)); names(r) <- names(files)
  subst(crop(r, project(roi, crs(r)), snap = "out"), 0, NA) / scale
}

#' Read an RGB orthomosaic
#' @param file RGB raster; a fourth (alpha) band, if present, masks pixels with value 0.
#' @param roi SpatVector used to crop the raster.
#' @return SpatRaster with layers `red`, `green` and `blue` (digital numbers).
read_rgb <- function(file, roi) {
  r <- rast(file); r <- crop(r, project(roi, crs(r)), snap = "out")
  if (nlyr(r) > 3) r <- mask(r[[1:3]], r[[4]], maskvalues = 0)
  setNames(r[[1:3]], c("red", "green", "blue"))
}

#' Stack a named list of SpatRasters, keeping the list names as layer names
#' @param l Named list of single-layer SpatRasters.
stack_list <- function(l) { r <- rast(l); names(r) <- names(l); r }

#' RGB vegetation indices (13)
#'
#' Indices use chromatic coordinates (R, G, B = band / sum of bands), except CIVE, which uses digital numbers.
#' @param b SpatRaster from `read_rgb`.
vi_rgb <- function(b) {
  s <- sum(b); R <- b$red / s; G <- b$green / s; B <- b$blue / s
  stack_list(list(CIVE = 0.441 * b$red - 0.811 * b$green + 0.385 * b$blue + 18.78745, ExG = 2 * G - R - B, ExGR = 2 * G - R - B - (1.4 * R - G), ExR = 1.4 * R - G,
    GLI = (2 * G - R - B) / (2 * G + R + B), MGRVI = (G^2 - R^2) / (G^2 + R^2), NDI = 128 * ((G - R) / (G + R) + 1), NGBDI = (G - B) / (G + B),
    RGBVI = (G^2 - R * B) / (G^2 + R * B), RGI = R / G, TGI = G - 0.39 * R - 0.61 * B, VARI = (G - R) / (G + R - B), VIgreen = (G - R) / (G + R)))
}

#' Multispectral vegetation indices (16)
#' @param b SpatRaster of reflectances with layers `green`, `red`, `red_edge`, `nir` and `blue` (see `blue_to_multispectral`).
#' @param L Soil adjustment factor of SAVI.
vi_multispectral <- function(b, L = 0.5) {
  G <- b$green; R <- b$red; E <- b$red_edge; N <- b$nir; B <- b$blue; NDVI <- (N - R) / (N + R); DVI <- N - R
  stack_list(list(CVI = N * R / G^2, DVI = DVI, GCI = N / G - 1, GNDVI = (N - G) / (N + G), MCARI1 = 1.2 * (2.5 * (N - R) - 1.3 * (N - G)),
    MCARI2 = 1.5 * (2.5 * (N - R) - 1.3 * (N - G)) / sqrt((2 * N + 1)^2 - (6 * N - 5 * sqrt(R)) - 0.5), MSAVI = (2 * N + 1 - sqrt((2 * N + 1)^2 - 8 * (N - R))) / 2,
    MSR = (N / R - 1) / sqrt(N / R + 1), NDRE = (N - E) / (N + E), NDVI = NDVI, OSAVI = (N - R) / (N + R + 0.16), RDVI = sqrt(NDVI * DVI),
    SAVI = (1 + L) * (N - R) / (N + R + L), SIPI = (N - B) / (N - R), SR = N / R, TVI = 0.5 * (120 * (N - G) - 200 * (R - G))))
}

#' Resample the RGB blue band to the multispectral grid (used by SIPI)
#' @param rgb SpatRaster from `read_rgb`.
#' @param multi SpatRaster from `read_multispectral` (target grid).
#' @param scale Divisor that converts the blue digital numbers to the 0-1 range (255 for 8-bit data).
blue_to_multispectral <- function(rgb, multi, scale = 255) resample(project(rgb$blue, crs(multi)), multi, method = "average") / scale

#' Circular buffers around the centroids of the experimental grid cells
#' @param grid SpatVector of the experimental grid (one polygon per tree position).
#' @param id Name of the attribute that identifies each cell.
#' @param radius Buffer radius (m).
crown_buffers <- function(grid, id, radius = 1) { p <- buffer(centroids(grid), radius); values(p) <- data.frame(id = grid[[id]][[1]]); p }

#' Median of each index within each buffer
#' @param r SpatRaster of indices.
#' @param pol Buffers from `crown_buffers`.
#' @param suffix Suffix of the pixel count column (`n_px_<suffix>`).
#' @return data.frame with `id`, the number of valid pixels and the median of each index.
extract_vi <- function(r, pol, suffix) {
  pol <- project(pol, crs(r))
  n <- extract(r[[1]], pol, fun = function(x, ...) sum(is.finite(x)), ID = FALSE)[[1]]
  d <- extract(r, pol, fun = median, na.rm = TRUE, ID = FALSE)
  setNames(cbind(pol$id, n, d), c("id", paste0("n_px_", suffix), names(r)))
}
