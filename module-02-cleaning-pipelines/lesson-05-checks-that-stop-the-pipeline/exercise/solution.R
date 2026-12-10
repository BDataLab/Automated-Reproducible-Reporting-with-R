# Exercise 2.5: SOLUTION

library(dplyr)
library(stringr)
library(here)
source(here("R", "course-check.R"))
source(here("R", "clean_linelist.R"))      # your functions, including validate_linelist()

# Helper for the self-check: a check that causes an error counts as "not yet".
safe <- function(expr) tryCatch(expr, error = function(e) FALSE)

check_epi_week_format <- function(df) {
  wrong <- df$epi_week[is.na(df$epi_week) | !str_detect(df$epi_week, "^[0-9]{4}-W[0-9]{2}$")]
  if (length(wrong) > 0) {
    stop("epi_week looks wrong: ", paste(unique(wrong), collapse = ", "), call. = FALSE)
  }
  invisible(df)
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
