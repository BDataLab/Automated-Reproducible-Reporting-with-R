# check-exercise.R: runs scripts/exercise.R and checks the function latest_reports().
# Run it from your project folder:   Rscript scripts/check-exercise.R   (or Source it in RStudio)

library(here)
source(here("R", "course-check.R"))
source(here("scripts", "exercise.R"))

m <- data.frame(
  state   = c("All", "Borno", "Niger", "All", "Borno", "Niger"),
  week_to = c("2026-W44", "2026-W44", "2026-W44", "2026-W46", "2026-W46", "2026-W46"),
  file    = paste0("f", 1:6, ".pdf"),
  status  = c("ok", "ok", "ok", "ok", "FAILED", "ok"))
r <- if (is.function(latest_reports)) tryCatch(latest_reports(m), error = function(e) NULL) else NULL

check_that("latest_reports() gives back a table", is.data.frame(r))
check_that("it keeps only the newest week (2026-W46)", is.data.frame(r) && nrow(r) > 0 && all(r$week_to == "2026-W46"))
check_that("it leaves out the report that failed (Borno, 2026-W46)", is.data.frame(r) && !("Borno" %in% r$state))
check_that("it keeps the two good reports of the newest week", is.data.frame(r) && nrow(r) == 2)
check_that("reports_table() can make links from the result", is.data.frame(r) && length(tryCatch(reports_table(r), error = function(e) "")) == 4)
check_summary()
