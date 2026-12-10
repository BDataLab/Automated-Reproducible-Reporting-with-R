# check-exercise.R: runs scripts/exercise.R and checks the function valid_week().
# Run it from your project folder:   Rscript scripts/check-exercise.R   (or Source it in RStudio)

library(here)
source(here("R", "course-check.R"))
source(here("scripts", "exercise.R"))

v <- function(x) if (is.function(valid_week)) isTRUE(tryCatch(valid_week(x), error = function(e) NA)) else FALSE
nv <- function(x) if (is.function(valid_week)) identical(tryCatch(valid_week(x), error = function(e) NA), FALSE) else FALSE

check_that("'2026-W44' is valid", v("2026-W44"))
check_that("'2026-W01' and '2026-W53' are valid", v("2026-W01") && v("2026-W53"))
check_that("'2026-44' and 'W44' are not valid", nv("2026-44") && nv("W44"))
check_that("'2026-W5' (one digit) is not valid", nv("2026-W5"))
check_that("'2026-W54' and '2026-W00' are not valid", nv("2026-W54") && nv("2026-W00"))
check_that("'' and NA are not valid, and the answer is always TRUE or FALSE", nv("") && nv(NA_character_))
check_summary()
