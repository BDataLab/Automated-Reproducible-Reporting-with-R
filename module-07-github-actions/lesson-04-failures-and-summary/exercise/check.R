# check-exercise.R: runs scripts/exercise.R and checks the function summary_md().
# Run it from your project folder:   Rscript scripts/check-exercise.R   (or Source it in RStudio)

library(here)
source(here("R", "course-check.R"))
source(here("scripts", "exercise.R"))

m <- data.frame(state = c("All", "Borno", "Niger"), week_to = "2026-W46", status = c("ok", "FAILED", "ok"), seconds = c(6, 5, 5))
r <- if (is.function(summary_md)) tryCatch(summary_md(m), error = function(e) NULL) else NULL
ok <- is.character(r) && length(r) >= 6

check_that("summary_md() gives back lines of text", ok)
check_that("the first line is the heading '## Weekly site build'", ok && identical(r[1], "## Weekly site build"))
check_that("it says '**3 reports** for 2026-W46: 2 ok, 1 failed.'", ok && "**3 reports** for 2026-W46: 2 ok, 1 failed." %in% r)
check_that("the table has a header and a separator line", ok && "| Area | Status |" %in% r && "|:-----|:-------|" %in% r)
check_that("there is one row for each report, such as '| Borno | FAILED |'", ok && all(c("| All | ok |", "| Borno | FAILED |", "| Niger | ok |") %in% r))
check_summary()
