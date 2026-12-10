# check-exercise.R: runs scripts/exercise.R and checks what it made.
# Run it from your project folder:   Rscript scripts/check-exercise.R   (or Source it in RStudio)

library(here)
source(here("R", "course-check.R"))
script <- here("scripts", "exercise.R")
run    <- function(...) suppressWarnings(system2("Rscript", c(shQuote(script), ...), stdout = TRUE, stderr = TRUE))
big    <- function(f) file.exists(f) && file.size(f) > 20000      # a real PDF, not an empty file

out <- run()
d   <- here("output", "reports")
check_that("the script runs without an error", is.null(attr(out, "status")))
check_that("output/reports/sitrep_2026-W40_Lagos.pdf exists", big(file.path(d, "sitrep_2026-W40_Lagos.pdf")))
check_that("output/reports/sitrep_2026-W40_All.pdf exists", big(file.path(d, "sitrep_2026-W40_All.pdf")))
check_that("no report was made for 2026-W46", length(list.files(d, pattern = "2026-W46")) == 0)
check_summary()
