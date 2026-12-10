# check-exercise.R: runs scripts/exercise.R and checks what it made.
# Run it from your project folder:   Rscript scripts/check-exercise.R   (or Source it in RStudio)

library(here)
source(here("R", "course-check.R"))
script <- here("scripts", "exercise.R")
run    <- function(...) suppressWarnings(system2("Rscript", c(shQuote(script), ...), stdout = TRUE, stderr = TRUE))
big    <- function(f) file.exists(f) && file.size(f) > 20000      # a real PDF, not an empty file

d    <- here("output", "reports")
out1 <- run("Niger")
check_that("the script runs with the argument Niger", is.null(attr(out1, "status")))
check_that("output/reports/sitrep_2026-W46_Niger.pdf exists", big(file.path(d, "sitrep_2026-W46_Niger.pdf")))
out2 <- run()
check_that("the script runs with no argument", is.null(attr(out2, "status")))
check_that("output/reports/sitrep_2026-W46_All.pdf exists", big(file.path(d, "sitrep_2026-W46_All.pdf")))
check_summary()
