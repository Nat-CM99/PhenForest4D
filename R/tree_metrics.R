drop_cols <- c("Tree_3", "TotalReturns_3", "HMAX_3", "HMEAN_3", "HSD_3", "HKUR_3", "HSKE_3", sprintf("H%02dTH_3", c(5, seq(10, 80, 5), 90, 95)),
  "IMAX_3", "IMIN_3", "IMEAN_3", "IMEDIAN_3", "IMODE_3", "IVAR_3", "ISD_3", "IKUR_3", "treeID_4", "Z_4", "n_4")

#' Crown metrics of one tree (own metrics, lidUrb, rLiDAR, lidR and, optionally, ITSMe)
#'
#' Crown diameters and perimeter come from the convex hull of the crown points after removing points farther than
#' 2 standard deviations from the mean X or Y. Column suffixes identify the source: `_1` lidUrb, `_3` rLiDAR, `_4` lidR.
#' @param seg LAS of the tree (without ground) with the `treeID` and `Intensity` attributes.
#' @param crown LAS of the crown points of the same tree.
#' @param id Tree ID.
#' @param plot If TRUE, saves crown area and volume plots in `out`.
#' @param out Output folder for the plots.
#' @param itsme If TRUE, adds the ITSMe projected crown area (`c_area_2`) and alpha-shape volume (`c_volume_2`).
#' @return One-row data.frame (see `docs/output_metrics.md`); `geometry_4` holds the concave hull of the crown.
tree_crown_metrics <- function(seg, crown, id, plot = FALSE, out = NULL, itsme = TRUE) {
  if (plot) for (x in c("plots_crown_area", "plots_crown_volume")) dir.create(file.path(out, x), recursive = TRUE, showWarnings = FALSE)
  rl <- rLiDAR::CrownMetrics(seg@data[, .(X, Y, Z, Intensity, treeID)])
  rl <- as.data.table(lapply(rl, unlist))
  cm <- crown_metrics(seg, func = .stdtreemetrics, geom = "concave")
  cm <- dplyr::left_join(cm, st_drop_geometry(crown_metrics(seg, func = .stdmetrics)), by = "treeID")
  cm <- dplyr::left_join(cm, st_drop_geometry(crown_metrics(seg, func = ~as.list(lmom::samlmu(Z)))), by = "treeID")
  hc <- max(crown$Z) - min(crown$Z)
  cc <- as.data.frame(crown@data[, c("X", "Y")])
  cc <- cc[abs(scale(cc$X)) < 2 & abs(scale(cc$Y)) < 2, ]
  cc <- cc[chull(cc$X, cc$Y), ]
  d <- as.matrix(dist(cc)); i <- which(d == max(d), arr.ind = TRUE)[1, ]
  a <- cc[i[1], ]; b <- cc[i[2], ]; ang <- atan2(b$Y - a$Y, b$X - a$X) + pi / 2
  pr <- with(cc, (X - a$X) * cos(ang) + (Y - a$Y) * sin(ang)); j <- c(which.min(pr), which.max(pr))
  cl <- rbind(cc, cc[1, ])
  crown@data$wood <- 0
  gc <- if (npoints(crown) > 200) green_crown_volume(crown, npts_in_clust = 200) else list(Green_crown_area = NA, Green_crow_volume = NA, mesh = NULL)
  if (plot && !is.null(gc$mesh)) { rgl::shade3d(gc$mesh, col = "chartreuse4"); rgl::snapshot3d(file.path(out, "plots_crown_volume", paste0("lidUrb_", id, ".png"))); rgl::close3d() }
  xyz <- crown@data[, c("X", "Y", "Z")]
  lt <- leaves_traits(xyz, layer_thickness = 0.2)
  lad <- setNames(lt$LAD_profile, c("h", "LAD")); br <- seq(0, max(lad$h), length.out = 11)
  lad_rel <- sapply(1:10, function(k) mean(lad$LAD[lad$h >= br[k] & (if (k < 10) lad$h < br[k + 1] else lad$h <= br[k + 1])], na.rm = TRUE))
  if (itsme) {
    if (plot) png(file.path(out, "plots_crown_area", paste0("ITSMe_", id, ".png")))
    ca <- projected_area_pc(xyz, plot = plot)
    if (plot) dev.off()
    cv <- alpha_volume_pc(xyz, plot = plot)
    if (plot) { rgl::snapshot3d(file.path(out, "plots_crown_volume", paste0("ITSMe_", id, ".png"))); rgl::close3d() }
  }
  df <- data.frame(id = id, hc = hc, Perimeter = sum(sqrt(diff(cl$X)^2 + diff(cl$Y)^2)), dap_maior_c = max(d), dap_perp_c = sqrt(sum((cc[j[1], ] - cc[j[2], ])^2)),
    LAI_1 = lt$LAI, TLA_1 = lt$TLA, c_area_1 = gc$Green_crown_area, c_volume_1 = gc$Green_crow_volume)
  if (itsme) { df$c_area_2 <- ca$pa; df$c_volume_2 <- cv$av }
  df <- cbind(df, setNames(as.data.frame(t(lad_rel)), paste0("LAD_", seq(10, 100, 10), "_1")), setNames(rl, paste0(names(rl), "_3")), setNames(cm, paste0(names(cm), "_4")))
  df[, !(names(df) %in% drop_cols)]
}

#' Write crown metrics as CSV and GeoPackage (concave crown hulls)
#' @param rows List of one-row data.frames from `tree_crown_metrics`.
#' @param out Output folder.
#' @param name Base name of the output files.
write_crown_metrics <- function(rows, out, name) {
  dir.create(out, recursive = TRUE, showWarnings = FALSE)
  d <- dplyr::bind_rows(rows); s <- st_as_sf(d, sf_column_name = "geometry_4")
  write.csv2(d[, names(d) != "geometry_4"], file.path(out, paste0(name, ".csv")), row.names = FALSE)
  st_write(s, file.path(out, paste0(name, ".gpkg")), append = FALSE, quiet = TRUE)
  invisible(s)
}

#' Crown metrics of the MLS trees (crown = `semantic` class 3)
#' @param files Tree files (`tree_<id>.laz`) with the `semantic` attribute.
#' @param out Output folder (`crown_metrics.csv`, `crown_metrics.gpkg`).
#' @param plot If TRUE, saves crown plots.
crown_metrics_mls <- function(files, out, plot = FALSE) {
  rows <- lapply(files, function(f) tryCatch({
    seg <- readLAS(f); id <- as.integer(tree_id(f)); seg@data$treeID <- id
    tree_crown_metrics(seg, filter_poi(seg, semantic == 3), id, plot, out, itsme = FALSE)
  }, error = function(e) { message("Crown metrics, ", basename(f), ": ", e$message); NULL }))
  write_crown_metrics(rows, out, "crown_metrics")
}

#' Crown metrics of the UAS-LiDAR trees (crown = upper `crown_rel` fraction of the tree height)
#' @param las Segmented, height-normalized LAS with the `treeID` attribute.
#' @param out Output folder (`crown_metrics_UAS.csv`, `crown_metrics_UAS.gpkg`).
#' @param crown_rel Relative crown length (fraction of the tree height, measured from the top).
#' @param plot If TRUE, saves crown plots.
crown_metrics_uas <- function(las, out, crown_rel = 0.65, plot = FALSE) {
  ids <- na.omit(unique(las$treeID))
  rows <- lapply(ids, function(id) tryCatch({
    seg <- filter_poi(las, treeID == id); ht <- max(seg$Z) - min(seg$Z)
    seg <- filter_poi(seg, Classification != 2 & Z >= 0)
    tree_crown_metrics(seg, filter_poi(seg, Z >= (1 - crown_rel) * ht), id, plot, out)
  }, error = function(e) { message("Crown metrics, tree ", id, ": ", e$message); NULL }))
  write_crown_metrics(rows, out, "crown_metrics_UAS")
}

#' Cumulative proportion of branch points by tenths of tree height
#' @param las LAS of the whole tree.
#' @param branches LAS of the branch points.
#' @param base Height of the tree base (m).
#' @param ht Tree height (m).
#' @return Numeric vector of length 10 (`d_10` to `d_100`): branch points below each height divided by all tree points.
branch_density <- function(las, branches, base, ht) {
  h <- base + ht * seq(0, 1, 0.1)
  cumsum(sapply(1:10, function(i) npoints(branches[branches$Z >= h[i] & branches$Z < h[i + 1]]) / npoints(las)))
}

#' Deflection angles of the stem axis
#'
#' The stem is cut into `n_slices - 1` horizontal slices whose thickness decreases upward (breaks at `(k / (n_slices - 1))^1.5`
#' of the height). Angle `i` (degrees) is the angle between the segments joining the centroids of slices i to i + 1 and
#' i + 1 to i + 2; it is NA when a slice has no points.
#' @param stem LAS of the stem points.
#' @param base,ht See `branch_density`.
#' @param n_slices Number of slice boundaries (`n_slices - 3` angles are returned).
stem_angles <- function(stem, base, ht, n_slices) {
  h <- base + seq(0, 1, length.out = n_slices)^1.5 * ht
  ct <- t(sapply(seq_len(n_slices - 1), function(i) {
    s <- stem@data[stem$Z >= h[i] & stem$Z < h[i + 1]]
    c(mean(s$X), mean(s$Y), mean(h[i:(i + 1)]))
  }))
  v <- diff(ct)
  sapply(seq_len(nrow(v) - 1), function(i) {
    v1 <- v[i, ]; v2 <- v[i + 1, ]
    if (anyNA(c(v1, v2))) return(NA)
    acos(max(min(sum(v1 * v2) / sqrt(sum(v1^2) * sum(v2^2)), 1), -1)) * 180 / pi
  })
}

#' Summary statistics of the stem angles
#' @param angles Numeric vector from `stem_angles`.
#' @return List with the 40% trimmed mean (`mean`), standard deviation (`sd`), 80th percentile (`max`), and the p-value and
#'   significance (alpha = 0.05) of a one-sided t-test of mean > 0; all NA if fewer than two angles are available.
test_angles <- function(angles) {
  angles <- na.omit(angles)
  if (length(angles) < 2) return(list(mean = NA, sd = NA, max = NA, p.value = NA, significant = NA))
  t <- t.test(angles, mu = 0, alternative = "greater")
  list(mean = mean(angles, trim = 0.4), sd = sd(angles), max = unname(quantile(angles, 0.8)), p.value = t$p.value, significant = t$p.value < 0.05)
}

#' Stem straightness class from the angle statistics (thresholds in degrees)
#' @param r List from `test_angles`.
classify_stem <- function(r) {
  m <- r$mean; s <- r$sd; mx <- r$max
  if (anyNA(c(m, s, mx))) return("undefined")
  if (!r$significant) return("straight")
  if (m > 5 && s < 3) return("leaning")
  if (m < 0.8 || (m < 1.2 && s < 2 && mx < 3)) return("straight")
  if (m < 2 && mx < 3) return("nearly straight")
  if (m < 2 && s < 2.5 && mx < 4) return("nearly straight")
  if (m < 4 && s < 3) return("slightly crooked")
  if (m < 6) return(if (s < 3.5) "crooked" else "irregularly crooked")
  if (m < 8) return(if (s < 4) "very crooked" else "very irregularly crooked")
  if (s > 5) return("sinuous")
  "highly irregular"
}

#' Branch distribution and stem straightness metrics for all trees
#' @param files Tree files (`tree_<id>.laz`) with the `semantic` attribute (1 stem, 2 branches).
#' @param out Output folder (`stem_branch_metrics.csv`).
#' @param n_slices Number of slice boundaries along the stem (see `stem_angles`).
stem_branch_metrics <- function(files, out, n_slices = 12) {
  dir.create(out, recursive = TRUE, showWarnings = FALSE)
  res <- lapply(files, function(f) tryCatch({
    las <- readLAS(f); stem <- las[las$semantic == 1]; branches <- las[las$semantic == 2]
    base <- min(las$Z); ht <- max(las$Z) - base
    a <- stem_angles(stem, base, ht, n_slices); r <- test_angles(a)
    cbind(data.frame(id = tree_id(f)), as.list(setNames(branch_density(las, branches, base, ht), paste0("d_", seq(10, 100, 10)))),
      data.frame(average_angle = r$mean, sd_angles = r$sd, classification = classify_stem(r)),
      as.list(setNames(a, paste0("angle_", seq_along(a)))))
  }, error = function(e) { message("Stem metrics, ", basename(f), ": ", e$message); NULL }))
  d <- dplyr::bind_rows(res)
  write.csv2(d, file.path(out, "stem_branch_metrics.csv"), row.names = FALSE)
  d
}
