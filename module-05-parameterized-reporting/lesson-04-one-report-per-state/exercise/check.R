# check-exercise.R: runs scripts/exercise.R and checks what it made.
# Run it from your project folder:   Rscript scripts/check-exercise.R   (or Source it in RStudio)

library(here)
source(here("R", "course-check.R"))
script <- here("scripts", "exercise.R")
run    <- function(...) suppressWarnings(system2("Rscript", c(shQuote(script), ...), stdout = TRUE, stderr = TRUE))
big    <- function(f) file.exists(f) && file.size(f) > 20000      # a real PDF, not an empty file

out <- run()
csv <- here("output", "reports", "exercise-results.csv")
check_that("the script runs without an error", is.null(attr(out, "status")))
check_that("both PDFs exist: Kano and Niger", big(here("output", "reports", "sitrep_2026-W46_Kano.pdf")) && big(here("output", "reports", "sitrep_2026-W46_Niger.pdf")))
res <- if (file.exists(csv)) read.csv(csv) else NULL
check_that("exercise-results.csv has 2 rows and the columns state, week_to, file, seconds", !is.null(res) && nrow(res) == 2 && all(c("state", "week_to", "file", "seconds") %in% names(res)))
check_that("the results list Kano and Niger", !is.null(res) && setequal(res$state, c("Kano", "Niger")))
check_summary()
