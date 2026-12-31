out <- "findings/f001_clustering/results"
dir.create(out, showWarnings = FALSE, recursive = TRUE)
x <- read.csv("reproduction/published/sathe-clustering.csv")
# For 20 respondents per village, each has 19 correlated peers. The variance
# multiplier assumes a common intravillage correlation and independent villages.
x$gap <- x$female - x$male
x$independent_se <- with(x, sqrt((sd_f^2 + sd_m^2) / (20 * villages_per_group)))
x$rho_threshold <- pmax(0, ((x$gap / (qnorm(.975) * x$independent_se))^2 - 1) / 19)
result <- do.call(rbind, lapply(c(0, .01, .05, .10), function(rho) {
  se <- x$independent_se * sqrt(1 + 19 * rho)
  data.frame(x, rho, se, p = 2 * pnorm(-abs(x$gap / se)))
}))
write.csv(result, "findings/f001_clustering/results/sathe-clustering.csv", row.names = FALSE)

library(testthat)
read_result <- function(name) {
  file <- paste0(name, ".csv")
  path <- file.path("findings/f001_clustering/results", file)
  if (!file.exists(path)) path <- file.path("reproduction/results", file)
  read.csv(path)
}
test_that("the correlation threshold gives a two-sided p of .05", {
  x <- read_result("sathe-clustering")
  y <- subset(x, rho == 0 & rho_threshold > 0)
  z <- abs(y$gap) / (y$independent_se * sqrt(1 + 19 * y$rho_threshold))
  expect_equal(2 * pnorm(-z), rep(.05, 5))
  all_rows <- subset(x, measure == "Participation" & cohort == "All")
  expect_equal(round(unique(all_rows$rho_threshold), 4), .0211)
  expect_true(all(diff(all_rows$p) > 0))
})
