tree_id <- function(f) stringr::str_extract(basename(f), "\\d+")

laz_to_las <- function(files, out) {
  dir.create(out, recursive = TRUE, showWarnings = FALSE)
  for (f in files) writeLAS(filter_duplicates(readLAS(f)), file.path(out, paste0(tools::file_path_sans_ext(basename(f)), ".las")))
}

move_processed_las <- function(results_path, las_path) {
  proc <- file.path(las_path, "processed"); dir.create(proc, showWarnings = FALSE)
  ids <- sub("^QSM_(.+)_t1_m1$", "\\1", tools::file_path_sans_ext(list.files(results_path, pattern = "\\.mat$")))
  file.rename(file.path(las_path, paste0(ids, ".las")), file.path(proc, paste0(ids, ".las")))
}

run_treeqsm <- function(treeqsm_path, results_path, las_path, matlab = "matlab") {
  p <- function(x) normalizePath(x, winslash = "/")
  dir.create(results_path, recursive = TRUE, showWarnings = FALSE)
  cmd <- sprintf("try, addpath('%s'); addpath(genpath('%s/src')); run_treeqsm('%s/', '%s'); catch ME, disp(getReport(ME)), end, exit", p(treeqsm_path), p(treeqsm_path), p(results_path), p(las_path))
  system2(matlab, c("-nodesktop", "-nosplash", "-wait", "-logfile", shQuote(file.path(p(results_path), "matlab.log")), "-r", shQuote(cmd)))
}

compile_treeqsm <- function(results_path) {
  d <- do.call(rbind, lapply(list.files(results_path, pattern = "\\.txt$", full.names = TRUE), function(f) {
    l <- do.call(rbind, strsplit(readLines(f), "\t"))
    data.frame(id = tree_id(f), variable = l[, 1], value = as.numeric(l[, 2]))
  }))
  d <- tidyr::pivot_wider(d, names_from = variable, values_from = value)
  write.csv2(d, file.path(results_path, "TreeQSM.csv"), row.names = FALSE)
  d
}

itsme_cloud_metrics <- function(pc, file, out, plot, r2, slice_thickness) {
  id <- tools::file_path_sans_ext(basename(file))
  pos <- tree_position_pc(pc = pc); h <- tree_height_pc(pc = pc)
  if (plot) png(file.path(out, "plots", paste0(id, ".png")))
  dbh <- dbh_pc(pc = pc, plot = plot, thresholdR2 = r2, slice_thickness = slice_thickness)
  if (plot) dev.off()
  crown <- readLAS(file); crown <- crown@data[crown$UserData == 3, c("X", "Y", "Z")]
  if (plot) png(file.path(out, "plots_crown_area", paste0(id, ".png")))
  ca <- projected_area_pc(crown, plot = plot)
  if (plot) dev.off()
  cv <- alpha_volume_pc(crown, plot = plot)
  if (plot) { rgl::snapshot3d(file.path(out, "plots_crown_volume", paste0(id, ".png"))); rgl::close3d() }
  data.frame(dbh = dbh$dbh, fdbh = dbh$fdbh, X = pos[1], Y = pos[2], ht = h$h, crown_area = ca$pa, crown_volume = cv$av)
}

itsme_qsm_metrics <- function(file_qsm, pc, r2) {
  q <- read_tree_qsm(file_qsm); cy <- q$cylinder; td <- q$treedata; br <- q$branch
  m <- list(
    stem_branch_angle = try(stem_branch_angle_qsm(branch = br)),
    stem_branch_cluster_size = try(stem_branch_cluster_size_qsm(cylinder = cy)),
    volume_below_55 = try(volume_below_55_qsm(cylinder = cy, treedata = td)),
    cylinder_length_volume_ratio = try(cylinder_length_volume_ratio_qsm(treedata = td)),
    shedding_ratio = try(shedding_ratio_qsm(branch = br, treedata = td, cylinder = cy)),
    branch_angle_ratio = try(branch_angle_ratio_qsm(branch = br)),
    relative_volume_ratio = try(relative_volume_ratio_qsm(cylinder = cy, treedata = td)),
    crown_evenness = try(crown_evenness_qsm(cylinder = cy)),
    stem_branch_radius = try(stem_branch_radius_qsm(cylinder = cy, treedata = td, pc = pc)),
    stem_branch_length = try(stem_branch_length_qsm(branch = br, treedata = td, pc = pc)),
    stem_branch_distance = try(stem_branch_distance_qsm(cylinder = cy, treedata = td, pc = pc)),
    dbh_height_ratio = try(dbh_height_ratio_qsm(treedata = td, pc = pc)),
    dbh_volume_ratio = try(dbh_volume_ratio_qsm(treedata = td, pc = pc)),
    crown_start_height = try(crown_start_height_qsm(treedata = td, cylinder = cy, pc = pc)),
    crown_height = try(crown_height_qsm(treedata = td, cylinder = cy, pc = pc)),
    crown_diameterheight_ratio = try(crown_diameterheight_ratio_qsm(treedata = td, cylinder = cy, pc = pc)),
    dbh_minradius_ratio = try(dbh_minradius_ratio_qsm(treedata = td, cylinder = cy, pc = pc, thresholdR2 = r2)))
  as.data.frame(t(unlist(m)))
}

itsme_metrics <- function(files, files_qsm, out, plot = FALSE, r2 = 0.01, slice_thickness = 0.1) {
  if (plot) for (x in c("plots", "plots_crown_area", "plots_crown_volume")) dir.create(file.path(out, x), recursive = TRUE, showWarnings = FALSE)
  res <- list()
  for (f in files) tryCatch({
    id <- tree_id(f); pc <- read_tree_pc(path = f)
    cl <- itsme_cloud_metrics(pc, f, out, plot, r2, slice_thickness)
    fq <- files_qsm[grepl(paste0("QSM_tree_", id, "_"), basename(files_qsm))]
    qm <- if (length(fq)) itsme_qsm_metrics(fq[1], pc, r2) else data.frame(row.names = 1)
    res[[id]] <- cbind(data.frame(id = id), setNames(cl, paste0("cloud.", names(cl))), if (ncol(qm)) setNames(qm, paste0("qsm.", names(qm))))
  }, error = function(e) warning("ITSMe, ", basename(f), ": ", e$message))
  d <- dplyr::bind_rows(res); d <- d[, colSums(!is.na(d)) > 0, drop = FALSE]
  write.csv2(d, file.path(out, "ITSMe+TreeQSM.csv"), row.names = FALSE)
  d
}

las_to_xyz <- function(files, out) {
  dir.create(out, recursive = TRUE, showWarnings = FALSE)
  for (f in files) data.table::fwrite(filter_duplicates(readLAS(f))@data[, .(X, Y, Z)], file.path(out, paste0(tools::file_path_sans_ext(basename(f)), ".xyz")), sep = " ", col.names = FALSE)
}

run_adtree <- function(adtree, inp, out, skeleton = FALSE) {
  dir.create(out, recursive = TRUE, showWarnings = FALSE)
  p <- function(x) shQuote(normalizePath(x, winslash = "/", mustWork = TRUE))
  system2(normalizePath(adtree, mustWork = TRUE), c(p(inp), p(out), if (skeleton) "-s"))
}

adtree_metrics <- function(files, out) {
  pct <- c(1, 2, 3, 4, 5, 10, 15, 25, 35, 45, 50, 55, 65, 75, 85, 95)
  pairs <- function(d, key, prefix) unlist(lapply(seq_len(nrow(d)), function(i) setNames(c(d$total_length[i], d$total_volume[i]), paste0(prefix, d[[key]][i], c("_length", "_volume")))))
  res <- list()
  for (f in files) tryCatch({
    q <- lidUrb::adtree2qsm(Morpho::obj2mesh(f)); cyl <- q$QSM; q <- qsm_topology(q)
    hmax <- max(cyl$endZ, na.rm = TRUE)
    rad <- sapply(pct, function(p) { s <- cyl$radius_cyl[cyl$startZ >= p / 100 * hmax - 0.1 & cyl$startZ <= p / 100 * hmax + 0.1]; if (length(s)) 200 * max(s, na.rm = TRUE) else NA })
    names(rad) <- paste0("h_", pct, "_d")
    ax <- q$Axes_metrics[q$Axes_metrics$axis_ID %in% 1:10, ]
    m <- c(rad, pairs(q$Branching_order_metrics, "branching_order", "Branching_order_"), pairs(q$Diameter_class_metrics, "diameter_class", "Diameter_class_"), pairs(ax, "axis_ID", "Axes_"))
    res[[length(res) + 1]] <- cbind(data.frame(id = tree_id(f), dap = 100 * q$DBH, total_volume = q$Volume, length = q$Length), as.data.frame(t(m)))
  }, error = function(e) message("AdTree, ", basename(f), ": ", e$message))
  d <- dplyr::bind_rows(res)
  write.csv2(d, file.path(out, "AdTree.csv"), row.names = FALSE)
  d
}
