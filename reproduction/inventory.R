# This inventory counts transcriptions, not reproduced model estimates.
paths <- list.files("reproduction/published", pattern = "[.]csv$", full.names = TRUE)
stopifnot(length(paths) > 0)
inventory <- do.call(rbind, lapply(paths, function(path) {
  x <- read.csv(path, check.names = FALSE)
  stopifnot(nrow(x) > 0, !anyDuplicated(names(x)))
  data.frame(source = basename(path), rows = nrow(x), columns = ncol(x), blank_cells = sum(is.na(x)))
}))
write.csv(inventory, "reproduction/results/inventory.csv", row.names = FALSE)
