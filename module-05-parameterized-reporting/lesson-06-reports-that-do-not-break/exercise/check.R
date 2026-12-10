# check-exercise.R: loads scripts/exercise.R and tests the function check_week_format().
# Run it from your project folder:   Rscript scripts/check-exercise.R   (or Source it in RStudio)

library(here)
source(here("R", "course-check.R"))

loaded <- tryCatch({ source(here("scripts", "exercise.R")); exists("check_week_format") }, error = function(e) FALSE)
f      <- function(x) tryCatch(isTRUE(check_week_format(x)), error = function(e) NA)

check_that("the script loads and defines check_week_format()", loaded)
check_that("2026-W40 is a good week", loaded && identical(f("2026-W40"), TRUE))
check_that("2026-40, W40, 2026-W4 and 2026-W040 are bad weeks", loaded && !any(vapply(c("2026-40", "W40", "2026-W4", "2026-W040"), f, NA), na.rm = FALSE))
check_that("a bad value gives FALSE, never an error (even NA)", loaded && identical(f(NA_character_), FALSE))
check_summary()
