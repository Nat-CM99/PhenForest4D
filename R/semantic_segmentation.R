#' Stem detection with TreeLS (Hough transform)
#' @param las LAS object of a single tree.
#' @return `las` with the logical `Stem` attribute.
treels_stem <- function(las) {
  map <- treeMap(tlsSample(las, smp.voxelize(0.02)), map.hough(min_density = 0.4), 0)
  stemPoints(treePoints(las, map, trp.crop()), stm.hough())
}

#' Merge LAS objects into one file
#' @param ... LAS objects.
#' @param out Output path without extension (".las" is added).
#' @return The merged LAS.
merge_las <- function(..., out) {
  l <- list(...); tmp <- file.path(tempdir(), paste0("merge_", seq_along(l), ".las"))
  for (i in seq_along(l)) writeLAS(l[[i]], tmp[i])
  ctg <- readLAScatalog(tmp); opt_output_files(ctg) <- out; opt_chunk_size(ctg) <- 10000
  catalog_retile(ctg); unlink(tmp)
  readLAS(paste0(out, ".las"))
}

las_fields <- c("X", "Y", "Z", "gpstime", "Intensity", "ReturnNumber", "NumberOfReturns", "ScanDirectionFlag", "EdgeOfFlightline", "Classification", "ScannerChannel",
  "Synthetic_flag", "Keypoint_flag", "Withheld_flag", "Overlap_flag", "ScanAngleRank", "ScanAngle", "UserData", "PointSourceID", "R", "G", "B", "NIR")

#' Run FSCT (via ForestClassR) on several files in a single Python process
#'
#' FSCT runs as a Python subprocess because its torch DataLoader can crash the R session when called through reticulate.
#' @param files LAS files (XYZ only) to classify.
#' @param python Python executable of the ForestClassR environment.
#' @return Paths of the FSCT outputs (`<file>_FSCT_output/segmented.las`), in the order of `files`.
fsct_batch <- function(files, python = reticulate::virtualenv_python("ForestClassR")) {
  py <- tempfile(fileext = ".py")
  writeLines(c(sprintf("import os, sys; os.chdir(r'%1$s'); sys.path.insert(0, r'%1$s'); exec(open('run.py').read())", system.file("python", package = "ForestClassR")),
    sprintf("for f in [%s]:", paste0("r'", normalizePath(files, winslash = "/"), "'", collapse = ", ")),
    "    try: run_fsct(f)", "    except Exception as e: print('FSCT failed:', f, e)"), py)
  system2(python, shQuote(py, type = "cmd")); unlink(py)
  file.path(sub("[.]las$", "_FSCT_output", files), "segmented.las")
}

#' Semantic segmentation of one tree into stem, branches and crown
#'
#' Combines the FSCT labels (0 terrain, 1 vegetation, 2 coarse woody debris, 3 stem/wood) with two TreeLS stem detections, the second run on the noise-filtered
#' cloud merged with the crown points. Leaf points below the crown base become "other"; stem points farther than
#' `max_dist` from the stem axis are reclassified by their FSCT label.
#' @param las LAS object of the tree, without ground points.
#' @param fsct FSCT output for the same points (`label` attribute, same point order as `las`).
#' @param crown_rel Relative crown length: the crown is the upper `crown_rel` fraction of the tree height.
#' @param max_dist Maximum horizontal distance (m) between a stem point and the stem centroid.
#' @param tmp Temporary file path (without extension) for the merged cloud.
#' @return LAS with the extra attribute `semantic` (1 stem, 2 branches, 3 crown, 9 other); auxiliary attributes are removed.
semantic_segmentation <- function(las, fsct, crown_rel, max_dist, tmp) {
  las <- treels_stem(las)
  las@data$label <- fsct@data$label
  h <- max(las$Z) - min(las$Z)
  nn <- nnFilter(las, d = 0.05, n = 30)
  crown <- las[las$label == 1 & (las$Z > (1 - crown_rel) * h)]
  stem <- treels_stem(merge_las(nn, crown, out = tmp))
  las@data$Stem <- NULL
  las@data[, c("X", "Y", "Z") := lapply(.SD, round, 4), .SDcols = c("X", "Y", "Z")]
  stem@data[, c("X", "Y", "Z") := lapply(.SD, round, 4), .SDcols = c("X", "Y", "Z")]
  las@data <- dplyr::left_join(las@data, unique(stem@data[, .(X, Y, Z, Stem)]), by = c("X", "Y", "Z"))
  las@data$Stem[is.na(las@data$Stem)] <- FALSE
  las <- las[las$label != 0 & las$Classification != 2]
  ctr <- las@data[las@data$Stem == TRUE, .(cx = mean(X), cy = mean(Y)), by = TreeID]
  las@data$cx <- ctr$cx[match(las$TreeID, ctr$TreeID)]; las@data$cy <- ctr$cy[match(las$TreeID, ctr$TreeID)]
  las@data$dist <- sqrt((las$X - las$cx)^2 + (las$Y - las$cy)^2)
  las$label <- ifelse(las$label == 1 & las$Z < (1 - crown_rel) * h, 9, las$label)
  far <- las$dist > max_dist | las$X < las$cx - max_dist | las$X > las$cx + max_dist | las$Y < las$cy - max_dist | las$Y > las$cy + max_dist
  las$Stem <- ifelse(las$Stem == TRUE & far %in% TRUE, FALSE, las$Stem)
  sem <- as.integer(ifelse(las$Stem == TRUE, 1, ifelse(las$label == 9, 9, ifelse(las$label == 3, 2, ifelse(las$label == 1, 3, 9)))))
  for (a in setdiff(names(las@data), las_fields)) las <- remove_lasattribute(las, a)
  add_lasattribute(las, sem, "semantic", "1 stem 2 branch 3 crown 9 other")
}

#' Semantic segmentation of all trees
#' @param files Individual-tree files (`tree_<id>.laz`).
#' @param out Output folder; receives `segmented/` (all classes), `filtered/` (stem + crown), `stem/` and `plots/`.
#' @param crown_rel,max_dist See `semantic_segmentation`.
#' @param colors Colors of the classes stem, branches, crown and other in the snapshots.
#' @param plot If TRUE, saves snapshots of each tree.
run_semantic_segmentation <- function(files, out, crown_rel = 0.65, max_dist = 0.5, colors = c("#5C4033", "#a14023", "#228B22", "gray"), plot = FALSE) {
  d <- setNames(file.path(out, c("temp", "segmented", "filtered", "stem", "plots")), c("temp", "seg", "filt", "stem", "plots"))
  for (x in d) dir.create(x, recursive = TRUE, showWarnings = FALSE)
  ids <- as.numeric(sub(".*?(\\d+)\\.la[sz]$", "\\1", basename(files)))
  no_ground <- function(f) { l <- readLAS(f); l[l$Classification != 2] }
  inp <- file.path(d["temp"], paste0("fsct_", ids, ".las"))
  for (i in seq_along(files)) { l <- no_ground(files[i]); writeLAS(LAS(data.frame(X = l$X, Y = l$Y, Z = l$Z)), inp[i]) }
  seg <- fsct_batch(inp)
  for (i in seq_along(files)) tryCatch({
    id <- ids[i]
    las <- semantic_segmentation(no_ground(files[i]), readLAS(seg[i]), crown_rel, max_dist, file.path(d["temp"], paste0("tree_", id)))
    filt <- las[las$semantic %in% c(1, 3)]; stem <- las[las$semantic == 1]
    if (plot) {
      w <- c(100, 100, 800, 1000)
      snapshot_las(las, file.path(d["plots"], paste0("tree_seg_", id, ".png")), "semantic", window = w, pal = colors)
      snapshot_las(filt, file.path(d["plots"], paste0("tree_filtered_", id, ".png")), "semantic", window = w)
      snapshot_las(stem, file.path(d["plots"], paste0("tree_stem_", id, ".png")), "Z", window = w)
    }
    for (x in list(list(las, "seg"), list(filt, "filt"), list(stem, "stem"))) writeLAS(x[[1]], file.path(d[x[[2]]], paste0("tree_", id, ".laz")))
    message("Tree ", i, "/", length(files), " done")
  }, error = function(e) message("Tree ", i, ": ", e$message))
  unlink(d["temp"], recursive = TRUE)
}
