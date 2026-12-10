# check-exercise.R: runs scripts/exercise.R and checks what it made.
# Run it from your project folder:   Rscript scripts/check-exercise.R   (or Source it in RStudio)

library(here)
source(here("R", "course-check.R"))
script <- here("scripts", "exercise.R")
run    <- function(...) suppressWarnings(system2("Rscript", c(shQuote(script), ...), stdout = TRUE, stderr = TRUE))
big    <- function(f) file.exists(f) && file.size(f) > 20000      # a real PDF, not an empty file

out <- run()
pdf <- here("output", "reports", "sitrep_2026-W46_Lagos.pdf")
check_that("the script runs without an error", is.null(attr(out, "status")))
check_that("it made output/reports/sitrep_2026-W46_Lagos.pdf", file.exists(pdf))
check_that("the PDF is a real report (bigger than 20 kB)", big(pdf))
check_that("the script printed where it saved the PDF", any(grepl("Saved", out, fixed = TRUE)) && any(grepl("Lagos", out, fixed = TRUE)))
check_summary()
