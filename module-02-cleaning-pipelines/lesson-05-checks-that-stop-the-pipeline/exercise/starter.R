# Exercise 2.5: write a new check
# Needs R/clean_linelist.R from the lessons (or copy code/end/R/clean_linelist.R from lesson 2.5).

library(dplyr)
library(stringr)
library(here)
source(here("R", "course-check.R"))
source(here("R", "clean_linelist.R"))      # your functions, including validate_linelist()

# Helper for the self-check: a check that causes an error counts as "not yet".
safe <- function(expr) tryCatch(expr, error = function(e) FALSE)

# TODO: finish check_epi_week_format(df).
#   Every epi_week must look like 2026-W40 (four digits, a dash, a W, two digits).
#   If any value is wrong (or missing), stop() with a message that starts with "epi_week"
#   and lists the wrong values. If all are fine, return df unchanged.
#   hint: str_detect(df$epi_week, "^[0-9]{4}-W[0-9]{2}$"), and look at validate_linelist() for the style
check_epi_week_format <- function(df) {
  df   # <- replace these lines
}


# ---- self-check: do not edit below this line ----
good <- tibble(epi_week = c("2026-W40", "2026-W41"))
bad  <- tibble(epi_week = c("2026-W40", "2026-40", "W41"))
res  <- try(check_epi_week_format(bad), silent = TRUE)
msg  <- if (inherits(res, "try-error")) conditionMessage(attr(res, "condition")) else ""
check_that("good epi weeks pass and the data come back unchanged", safe(identical(check_epi_week_format(good), good)))
check_that("bad epi weeks stop the code", safe(inherits(res, "try-error")))
check_that("the message says epi_week and lists the bad values (2026-40 and W41)",
           safe(grepl("epi_week", msg, fixed = TRUE) && grepl("2026-40", msg, fixed = TRUE) && grepl("W41", msg, fixed = TRUE)))
check_that("a missing epi_week (NA) also stops the code",
           safe(inherits(try(check_epi_week_format(tibble(epi_week = c("2026-W40", NA))), silent = TRUE), "try-error")))
check_summary()
