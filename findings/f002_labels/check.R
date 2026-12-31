out <- "findings/f002_labels/results"
dir.create(out, showWarnings = FALSE, recursive = TRUE)
x <- read.csv("reproduction/published/sathe-labels.csv")
# Replicate the paper's respondent-level z-test. The tables omit the
# village means needed to estimate sampling variation across villages.
result <- transform(x, difference = mean_a - mean_b, se = sqrt(sd_a^2 / n_a + sd_b^2 / n_b))
result$p <- 2 * pnorm(-abs(result$difference / result$se))
result$agrees <- (result$p < .05) == result$journal_significant
write.csv(result, "findings/f002_labels/results/sathe-labels.csv", row.names = FALSE)

library(testthat)
read_result <- function(name) {
  file <- paste0(name, ".csv")
  path <- file.path("findings/f002_labels/results", file)
  if (!file.exists(path)) path <- file.path("reproduction/results", file)
  read.csv(path)
}
test_that("sathe labels follows the printed comparison", {
  x <- read_result("sathe-labels")
  expect_equal(x$row[!x$agrees], 5)
  r <- subset(x, row == 5)
  expect_equal(r$difference, 8.84)
  expect_true(r$working_paper_significant)
  expect_lt(r$p, .000001)
  expect_lt(2 * pnorm(-8.82 / sqrt(16.57^2 / 220 + 12.37^2 / 100)), .000001)
})
