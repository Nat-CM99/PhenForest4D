treels_stem <- function(las) {
  map <- treeMap(tlsSample(las, smp.voxelize(0.02)), map.hough(min_density = 0.4), 0)
  stemPoints(treePoints(las, map, trp.crop()), stm.hough())
}

merge_las <- function(..., out) {
  l <- list(...); tmp <- file.path(tempdir(), paste0("merge_", seq_along(l), ".las"))
  for (i in seq_along(l)) writeLAS(l[[i]], tmp[i])
  ctg <- readLAScatalog(tmp); opt_output_files(ctg) <- out; opt_chunk_size(ctg) <- 10000
  catalog_retile(ctg)
  readLAS(paste0(out, ".las"))
}

fsct_segment <- function(las, tmp, python = reticulate::virtualenv_python("ForestClassR")) {
  f <- normalizePath(file.path(tmp, "fsct_input.las"), winslash = "/", mustWork = FALSE); out <- file.path(tmp, "fsct_input_FSCT_output")
  writeLAS(LAS(data.frame(X = las$X, Y = las$Y, Z = las$Z)), f)
  code <- sprintf("import os; os.chdir(r'%s'); exec(open('run.py').read()); run_fsct(r'%s')", system.file("python", package = "ForestClassR"), f)
  if (system2(python, c("-c", shQuote(code, type = "cmd"))) != 0) stop("FSCT failed")
  s <- readLAS(file.path(out, "segmented.las")); unlink(c(f, out), recursive = TRUE); s
}

semantic_segmentation <- function(las, crown_rel, max_dist, tmp) {
  las <- las[las$Classification != 2]
  fsct <- fsct_segment(las, dirname(tmp))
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
  las$UserData <- as.integer(ifelse(las$Stem == TRUE, 1, ifelse(las$label == 9, 9, ifelse(las$label == 3, 2, ifelse(las$label == 1, 3, 9)))))
  las
}

run_semantic_segmentation <- function(files, out, crown_rel = 0.65, max_dist = 0.5, colors = c("#5C4033", "#a14023", "#228B22", "gray"), plot = FALSE) {
  d <- setNames(file.path(out, c("temp", "segmented", "filtered", "stem", "plots")), c("temp", "seg", "filt", "stem", "plots"))
  for (x in d) dir.create(x, recursive = TRUE, showWarnings = FALSE)
  for (i in seq_along(files)) tryCatch({
    id <- as.numeric(sub(".*?(\\d+)\\.la[sz]$", "\\1", basename(files[i])))
    las <- semantic_segmentation(readLAS(files[i]), crown_rel, max_dist, file.path(d["temp"], paste0("tree_", id)))
    las@data$TreeID <- id
    filt <- las[las$UserData %in% c(1, 3)]; stem <- las[las$UserData == 1]
    if (plot) {
      w <- c(100, 100, 800, 1000)
      snapshot_las(las, file.path(d["plots"], paste0("tree_seg_", id, ".png")), "UserData", window = w, pal = colors)
      snapshot_las(filt, file.path(d["plots"], paste0("tree_filtered_", id, ".png")), "Stem", window = w)
      snapshot_las(stem, file.path(d["plots"], paste0("tree_stem_", id, ".png")), "Z", window = w)
    }
    for (x in list(list(las, "seg"), list(filt, "filt"), list(stem, "stem"))) writeLAS(x[[1]], file.path(d[x[[2]]], paste0("tree_", id, ".laz")))
    message("Tree ", i, "/", length(files), " done")
  }, error = function(e) message("Tree ", i, ": ", e$message))
}
