# check-exercise.R: runs scripts/exercise.R and checks summary_line() and exit_status().
# Run it from your project folder:   Rscript scripts/check-exercise.R   (or Source it in RStudio)

library(here)
source(here("R", "course-check.R"))
source(here("scripts", "exercise.R"))

s1 <- tryCatch(summary_line("2026-W44", 7, 0, 50.6), error = function(e) "")
s2 <- tryCatch(summary_line("2026-W46", 6, 1, 12.2), error = function(e) "")
s3 <- tryCatch(summary_line("2026-W46", 7, 3, 99), error = function(e) "")
check_that("summary_line() gives the exact sentence for a good build", identical(s1, "Site for 2026-W44 built in 51 s: 7 reports, 0 broken links"))
check_that("it says '1 broken link' for one", identical(s2, "Site for 2026-W46 built in 12 s: 6 reports, 1 broken link"))
check_that("it says '3 broken links' for three", identical(s3, "Site for 2026-W46 built in 99 s: 7 reports, 3 broken links"))
check_that("exit_status(0) is 0", identical(as.numeric(tryCatch(exit_status(0), error = function(e) NA)), 0))
check_that("exit_status(2) is 1", identical(as.numeric(tryCatch(exit_status(2), error = function(e) NA)), 1))
check_summary()
