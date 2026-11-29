#' Save a 3D snapshot of a point cloud to PNG
#' @param las LAS object.
#' @param path Output PNG file.
#' @param color Attribute used to color the points.
#' @param rot_m Optional 4 x 4 rgl rotation matrix (`userMatrix`) defining the view; NULL keeps the default view.
#' @param window rgl window rectangle (left, top, right, bottom) in pixels.
#' @param ... Further arguments passed to `lidR::plot()` (e.g. `pal`).
snapshot_las <- function(las, path, color = "TreeID", rot_m = NULL, window = c(100, 100, 1200, 1000), ...) {
  plot(las, color = color, size = 0.5, bg = "white", ...)
  if (!is.null(rot_m)) rgl::par3d(userMatrix = rot_m)
  rgl::par3d(windowRect = window)
  rgl::snapshot3d(path)
  rgl::close3d()
}

#' Match the CRS of a vector layer to a point cloud
#'
#' Reprojects `x` to the CRS of `ref`; if `ref` has no CRS (e.g. local coordinates), the CRS of `x` is removed instead.
#' @param x sf object.
#' @param ref LAS, LAScatalog or sf object used as reference.
match_crs <- function(x, ref) if (is.na(st_crs(ref))) st_set_crs(x, NA) else st_transform(x, st_crs(ref))

#' Clip planting rows from a normalized point cloud
#' @param ctg Height-normalized LAScatalog.
#' @param rows sf polygons, one per planting row.
#' @param out Output folder; files are named `row_<i><ext>`.
#' @param ext Output file extension (".laz" or ".las").
#' @param plot If TRUE, saves a snapshot of each row colored by classification.
#' @param rot_m Optional rgl rotation matrix for the snapshots (see `snapshot_las`).
clip_planting_rows <- function(ctg, rows, out, ext = ".laz", plot = FALSE, rot_m = NULL) {
  dir.create(out, recursive = TRUE, showWarnings = FALSE)
  rows <- match_crs(rows, ctg)
  for (i in seq_len(nrow(rows))) tryCatch({
    las <- filter_poi(clip_roi(ctg, rows[i, ]), Z >= 0)
    writeLAS(las, file.path(out, paste0("row_", i, ext)))
    if (plot) snapshot_las(las, file.path(out, sprintf("row_%d.png", i)), "Classification", rot_m, pal = rainbow)
  }, error = function(e) warning(sprintf("Row %d: %s", i, e$message)))
}

#' Run 3DFin (command-line interface) on each planting row
#' @param files Point cloud files, one per row.
#' @param out Output folder for the 3DFin results.
#' @param params_file 3DFin parameter file (`3DFinconfig.ini`).
#' @param fin_cmd 3DFin executable (see `docs/install_3DFin.md`).
run_3dfin <- function(files, out, params_file, fin_cmd = "3DFin") {
  if (!nzchar(Sys.which(fin_cmd))) stop("3DFin executable not found: ", fin_cmd, ". Set fin_cmd (docs/install_3DFin.md).")
  dir.create(out, recursive = TRUE, showWarnings = FALSE)
  old <- Sys.getenv("PYTHONIOENCODING"); Sys.setenv(PYTHONIOENCODING = "utf-8"); on.exit(Sys.setenv(PYTHONIOENCODING = old))
  ok <- vapply(files, function(f) {
    s <- system2(fin_cmd, c("cli", shQuote(normalizePath(f)), shQuote(normalizePath(out)), shQuote(normalizePath(params_file)), "--normalize", "--export_txt"))
    if (s != 0) warning("3DFin failed: ", basename(f)) else message("3DFin: ", basename(f))
    s == 0
  }, TRUE)
  if (!any(ok)) stop("3DFin failed on all files")
}

#' Read the 3DFin tree table (`dbh_and_heights*.txt`)
#' @param files 3DFin text outputs.
#' @return data.frame with total height `ht` (m), `dbh` (cm) and stem position `X`, `Y`; trees with DBH = 0 are dropped.
read_3dfin_results <- function(files) {
  do.call(rbind, lapply(files, function(f) {
    l <- readLines(f); l <- l[l != ""]
    d <- as.data.frame(do.call(rbind, lapply(strsplit(trimws(l), "\\s+"), function(p) as.numeric(p[1:4]))))
    d <- setNames(d, c("ht", "dbh", "X", "Y")); d$dbh <- d$dbh * 100
    d[d$dbh != 0, ]
  }))
}

#' Post-segmentation filters for the 3DFin instance segmentation
#'
#' Applied to each row: ground removal and deduplication, merging of segments whose centroids are closer than `min_dist`
#' (Euclidean distance), removal of points above the first vertical gap in the height histogram (vertical continuity),
#' and removal of segments that are too sparse (relative density) or too short (relative size).
#' @param files 3DFin segmented clouds (`*tree_ID_dist_axes*.las`), one per row; the row number is read from `row_<n>` in the file name.
#' @param out Output folder for the individual trees (`tree_<id>.laz`), `tree_location.csv` and `plots/`.
#' @param global_id Offset added to the tree labels so that IDs are unique across rows.
#' @param rot_m Optional rgl rotation matrix for the row snapshots.
#' @param min_dist Maximum horizontal distance (m) between segment centroids for them to be merged into one tree.
#' @param min_density Fraction of the tree points; 0.5 m height bins with fewer points are gaps, and points above the first internal gap are removed.
#' @param rel_density Minimum ratio between the number of points of a tree and the mean point density of its row (points m-2).
#' @param min_height Minimum vertical extent (m) of a tree.
#' @param id_col Tree ID attribute written by 3DFin.
#' @param plot_rows,plot_trees If TRUE, save snapshots of each row (before and after merging) and of each kept tree.
#' @return data.frame with the position (`X`, `Y`), `id` and `row` of each kept tree (invisibly).
refine_instance_segmentation <- function(files, out, global_id = 0, rot_m = NULL, min_dist = 1.15, min_density = 0.001, rel_density = 2, min_height = 3.5,
                                         id_col = "tree_ID", plot_rows = FALSE, plot_trees = FALSE) {
  out_p <- file.path(out, "plots"); dir.create(out_p, recursive = TRUE, showWarnings = FALSE)
  loc <- data.frame()
  for (f in files) try({
    las <- readLAS(f, select = "xyzicrnt0"); las <- las[las$Classification != 2, ]
    las <- filter_duplicates(las); las <- las[las$Z >= 0, ]
    if (id_col == "tree_id") las <- filter_poi(las, las@data[[id_col]] != 0)
    row <- sub(".*row_(\\d+).*", "\\1", basename(f))
    xy <- las@data[, .(xc = mean(X), yc = mean(Y)), by = id_col]
    dm <- as.matrix(dist(xy[, .(xc, yc)]))
    lab <- xy[[id_col]]; cur <- min(lab, na.rm = TRUE)
    for (j in seq_len(nrow(xy))) if (lab[j] == xy[[id_col]][j]) {
      nb <- which(dm[j, ] <= min_dist & lab == xy[[id_col]])
      if (length(nb)) lab[nb] <- (cur <- cur + 1)
    }
    lt <- data.table(id = xy[[id_col]], tree_label = lab); setnames(lt, "id", id_col)
    las@data <- merge(las@data, lt, by = id_col, all.x = TRUE)
    las@data$tree_label <- las@data$tree_label + global_id
    if (plot_rows) {
      snapshot_las(las, file.path(out_p, paste0("seg_", row, ".png")), id_col, rot_m)
      snapshot_las(las, file.path(out_p, paste0("seg_clean_", row, ".png")), "tree_label", rot_m)
    }
    ids <- unique(las$tree_label)
    dens <- npoints(las) / as.numeric(st_area(las))
    for (id in ids) {
      tree <- las[las$tree_label == id, ]
      h <- hist(tree$Z, breaks = seq(0, ceiling(max(tree$Z)), 0.5), plot = FALSE)
      low <- which(h$counts < min_density * sum(h$counts))
      for (g in split(low, cumsum(c(1, diff(low) != 1)))) {
        if (length(g) && min(g) > 1 && max(g) < length(h$counts) && any(h$counts[1:(min(g) - 1)] > 0) && any(h$counts[(max(g) + 1):length(h$counts)] > 0)) {
          tree <- tree[tree$Z < h$breaks[min(g)], ]; break
        }
      }
      if (npoints(tree) / dens > rel_density && diff(range(tree$Z)) > min_height) {
        if (plot_trees) snapshot_las(tree, file.path(out_p, paste0("tree_", id, ".png")), "Z")
        writeLAS(tree, file.path(out, paste0("tree_", id, ".laz")))
        loc <- rbind(loc, data.frame(X = mean(tree$X), Y = mean(tree$Y), id = id, row = row))
      }
    }
    global_id <- max(ids)
  })
  write.csv2(loc, file.path(out, "tree_location.csv"), row.names = FALSE)
  invisible(loc)
}

#' Individual-tree segmentation of UAS-LiDAR data (LMF treetops + silva2016)
#' @param ctg Height-normalized LAS or LAScatalog.
#' @param chm Canopy height model (SpatRaster).
#' @param ws Window size of the local maximum filter: a number (m) or a function of height (see `lidR::lmf`).
#' @param max_cr_factor Maximum crown radius as a fraction of tree height (`lidR::silva2016`).
#' @param exclusion Pixels below this fraction of the treetop height are excluded from the crown (`lidR::silva2016`).
#' @param out Output folder for `ttops.gpkg` and, for a catalog, the segmented tiles (`tiles/`).
#' @return Segmented LAS, or LAScatalog of the segmented tiles, with the `treeID` attribute.
segment_trees_silva2016 <- function(ctg, chm, ws, max_cr_factor, exclusion, out) {
  dir.create(out, recursive = TRUE, showWarnings = FALSE)
  ttops <- locate_trees(ctg, lmf(ws)); ttops$treeID <- seq_len(nrow(ttops))
  st_write(ttops, file.path(out, "ttops.gpkg"), append = FALSE, quiet = TRUE)
  if (is(ctg, "LAScatalog")) {
    dir.create(file.path(out, "tiles"), showWarnings = FALSE)
    opt_output_files(ctg) <- file.path(out, "tiles", "{*}_seg")
  }
  segment_trees(ctg, silva2016(chm, ttops, max_cr_factor = max_cr_factor, exclusion = exclusion))
}
