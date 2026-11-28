snapshot_las <- function(las, path, color = "TreeID", rot_m = NULL, window = c(100, 100, 1200, 1000), ...) {
  plot(las, color = color, size = 0.5, bg = "white", ...)
  if (!is.null(rot_m)) rgl::par3d(userMatrix = rot_m)
  rgl::par3d(windowRect = window)
  rgl::snapshot3d(path)
  rgl::close3d()
}

clip_planting_rows <- function(ctg, rows, out, ext = ".laz", plot = FALSE, rot_m = NULL) {
  dir.create(out, recursive = TRUE, showWarnings = FALSE)
  rows <- st_transform(rows, st_crs(ctg))
  for (i in seq_len(nrow(rows))) tryCatch({
    las <- filter_poi(clip_roi(ctg, rows[i, ]), Z >= 0)
    writeLAS(las, file.path(out, paste0("row_", i, ext)))
    if (plot) snapshot_las(las, file.path(out, sprintf("row_%d.png", i)), "Classification", rot_m, pal = rainbow)
  }, error = function(e) warning(sprintf("Row %d: %s", i, e$message)))
}

run_3dfin <- function(files, out, params_file, fin_cmd = "3DFin") {
  dir.create(out, recursive = TRUE, showWarnings = FALSE)
  old <- Sys.getenv("PYTHONIOENCODING"); Sys.setenv(PYTHONIOENCODING = "utf-8"); on.exit(Sys.setenv(PYTHONIOENCODING = old))
  for (f in files) {
    s <- system2(fin_cmd, c("cli", shQuote(normalizePath(f)), shQuote(normalizePath(out)), shQuote(normalizePath(params_file)), "--normalize", "--export_txt"))
    if (s != 0) warning("3DFin failed: ", basename(f)) else message("3DFin: ", basename(f))
  }
}

read_3dfin_results <- function(files) {
  do.call(rbind, lapply(files, function(f) {
    l <- readLines(f); l <- l[l != ""]
    d <- as.data.frame(do.call(rbind, lapply(strsplit(trimws(l), "\\s+"), function(p) as.numeric(p[1:4]))))
    d <- setNames(d, c("ht", "dbh", "X", "Y")); d$dbh <- d$dbh * 100
    d[d$dbh != 0, ]
  }))
}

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
        write.csv2(loc, file.path(out, "tree_location.csv"), row.names = FALSE)
      }
    }
    global_id <- max(ids)
  })
  invisible(loc)
}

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
