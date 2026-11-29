#' Tree ID from a file name (first sequence of digits)
#' @param f File path(s).
tree_id <- function(f) stringr::str_extract(basename(f), "\\d+")

#' Run TreeQSM in parallel MATLAB sessions
#'
#' The `.xyz` files are split among `workers` independent MATLAB processes (`matlab -batch`); the Parallel Computing Toolbox is not required.
#' @param treeqsm_path Folder of the TreeQSM copy in this repository (contains `run_treeqsm.m` and `src/`).
#' @param results_path Output folder for the QSMs (`.mat`, `.txt`), MATLAB logs and `plots/`.
#' @param xyz_path Folder with one `.xyz` file (X Y Z) per tree.
#' @param matlab MATLAB executable.
#' @param workers Number of parallel MATLAB sessions.
run_treeqsm <- function(treeqsm_path, results_path, xyz_path, matlab = "matlab", workers = 4) {
  if (!nzchar(Sys.which(matlab))) stop("MATLAB executable not found: ", matlab, ". Set matlab (docs/install_TreeQSM.md).")
  p <- function(x) normalizePath(x, winslash = "/")
  dir.create(results_path, recursive = TRUE, showWarnings = FALSE)
  f <- list.files(xyz_path, "\\.xyz$"); n <- min(workers, length(f)); if (!n) stop("No .xyz files in ", xyz_path)
  cmd <- vapply(split(f, rep_len(seq_len(n), length(f))), function(b) sprintf("addpath('%s'); addpath(genpath('%s/src')); run_treeqsm('%s/', '%s', true, {%s})",
    p(treeqsm_path), p(treeqsm_path), p(results_path), p(xyz_path), paste0("'", b, "'", collapse = ",")), "")
  args <- lapply(seq_len(n), function(i) c("-batch", shQuote(cmd[i], type = "cmd"), "-logfile", shQuote(file.path(p(results_path), paste0("matlab_", i, ".log")), type = "cmd")))
  cl <- parallel::makeCluster(n); on.exit(parallel::stopCluster(cl))
  s <- unlist(parallel::parLapply(cl, args, function(a, m) system2(m, a), m = matlab))
  if (any(s != 0)) warning("MATLAB failed in ", sum(s != 0), " of ", n, " sessions; see matlab_*.log in ", results_path)
  if (!length(list.files(results_path, "\\.mat$"))) stop("TreeQSM produced no models; see matlab_*.log in ", results_path)
}

#' Compile the TreeQSM tree attributes into one table
#' @param results_path TreeQSM output folder (tree attribute `.txt` files).
#' @return data.frame with one row per tree, also written to `TreeQSM.csv`.
compile_treeqsm <- function(results_path) {
  d <- do.call(rbind, lapply(list.files(results_path, pattern = "\\.txt$", full.names = TRUE), function(f) {
    l <- do.call(rbind, strsplit(readLines(f), "\t"))
    data.frame(id = tree_id(f), variable = l[, 1], value = as.numeric(l[, 2]))
  }))
  d <- tidyr::pivot_wider(d, names_from = variable, values_from = value)
  write.csv2(d, file.path(results_path, "TreeQSM.csv"), row.names = FALSE)
  d
}

#' ITSMe point cloud metrics of one tree
#' @param pc Tree point cloud (data.frame X, Y, Z) read with `ITSMe::read_tree_pc`.
#' @param file LAS file of the tree with the `semantic` attribute (crown = 3).
#' @param out Output folder (plots are saved in its `plots*` subfolders).
#' @param plot If TRUE, saves the DBH, crown area and crown volume plots.
#' @param r2 Threshold of the circle fit used by `ITSMe::dbh_pc` (`thresholdR2`).
#' @param slice_thickness Thickness (m) of the slice at breast height used to fit the DBH.
#' @return One-row data.frame: `dbh`, `fdbh` (m), position `X`, `Y`, height `ht` (m), `crown_area` (m2), `crown_volume` (m3).
itsme_cloud_metrics <- function(pc, file, out, plot, r2, slice_thickness) {
  id <- tools::file_path_sans_ext(basename(file))
  pos <- tree_position_pc(pc = pc); h <- tree_height_pc(pc = pc)
  if (plot) png(file.path(out, "plots", paste0(id, ".png")))
  dbh <- dbh_pc(pc = pc, plot = plot, thresholdR2 = r2, slice_thickness = slice_thickness)
  if (plot) dev.off()
  crown <- readLAS(file); crown <- crown@data[crown$semantic == 3, c("X", "Y", "Z")]
  if (plot) png(file.path(out, "plots_crown_area", paste0(id, ".png")))
  ca <- projected_area_pc(crown, plot = plot)
  if (plot) dev.off()
  cv <- alpha_volume_pc(crown, plot = plot)
  if (plot) { rgl::snapshot3d(file.path(out, "plots_crown_volume", paste0(id, ".png"))); rgl::close3d() }
  data.frame(dbh = dbh$dbh, fdbh = dbh$fdbh, X = pos[1], Y = pos[2], ht = h$h, crown_area = ca$pa, crown_volume = cv$av)
}

#' ITSMe structural metrics from a TreeQSM model
#' @param file_qsm TreeQSM `.mat` file.
#' @param pc Tree point cloud (see `itsme_cloud_metrics`).
#' @param r2 Threshold of the circle fit (`thresholdR2`).
#' @return One-row data.frame; metrics that fail are returned as NA.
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
  m <- lapply(m, function(x) if (inherits(x, "try-error")) NA else x)
  as.data.frame(t(unlist(m)))
}

#' ITSMe point cloud and QSM metrics for all trees
#' @param files Tree files (`tree_<id>.laz`) with the `semantic` attribute.
#' @param files_qsm TreeQSM `.mat` files (`QSM_tree_<id>_*.mat`); trees without a QSM get only the point cloud metrics.
#' @param out Output folder (`ITSMe+TreeQSM.csv`).
#' @param plot,r2,slice_thickness See `itsme_cloud_metrics`.
#' @return data.frame with columns prefixed `cloud.` and `qsm.`; columns that are NA for every tree are dropped.
itsme_metrics <- function(files, files_qsm, out, plot = FALSE, r2 = 0.01, slice_thickness = 0.1) {
  dir.create(out, recursive = TRUE, showWarnings = FALSE)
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

#' Export point clouds as `.xyz` text files (X Y Z, duplicates removed)
#' @param files LAS/LAZ files.
#' @param out Output folder.
las_to_xyz <- function(files, out) {
  dir.create(out, recursive = TRUE, showWarnings = FALSE)
  for (f in files) data.table::fwrite(filter_duplicates(readLAS(f))@data[, .(X, Y, Z)], file.path(out, paste0(tools::file_path_sans_ext(basename(f)), ".xyz")), sep = " ", col.names = FALSE)
}

#' Run AdTree on a folder of `.xyz` files
#' @param adtree AdTree executable.
#' @param inp Input `.xyz` file or folder.
#' @param out Output folder for the meshes (`.obj`).
#' @param skeleton If TRUE, also exports the skeletons (`-s`).
run_adtree <- function(adtree, inp, out, skeleton = FALSE) {
  dir.create(out, recursive = TRUE, showWarnings = FALSE)
  p <- function(x) shQuote(normalizePath(x, winslash = "/", mustWork = TRUE))
  system2(normalizePath(adtree, mustWork = TRUE), c(p(inp), p(out), if (skeleton) "-s"))
}

#' QSM metrics of the AdTree models (lidUrb)
#'
#' Diameters `h_<p>_d` are twice the largest cylinder radius whose base lies within 0.1 m of `p`% of the model height.
#' @param files AdTree branch meshes (`*branches*.obj`).
#' @param out Output folder (`AdTree.csv`).
#' @return data.frame with `dap` and `h_<p>_d` (cm), `total_volume` (m3), `length` (m) and length/volume by branching order, diameter class (m) and axis (first 10 axes).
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
