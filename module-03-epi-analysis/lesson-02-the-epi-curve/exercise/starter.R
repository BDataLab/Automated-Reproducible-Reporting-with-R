# Exercise 3.2: one state, one curve
# Needs R/epi_functions.R from the lessons (or copy code/end/R/epi_functions.R from this lesson).

library(readr)
library(dplyr)
library(ggplot2)
library(here)
source(here("R", "course-check.R"))
source(here("R", "epi_functions.R"))      # your functions from the lessons (bdl_teal, count_pct, ...)

safe <- function(expr) tryCatch(expr, error = function(e) FALSE)

linelist   <- read_csv(here("data", "clean", "linelist_clean.csv"), show_col_types = FALSE)
population <- read_csv(here("data", "reference", "population.csv"), show_col_types = FALSE)

# TODO 1: finish peak_week(). It returns the epi_week with the most cases, e.g. "2026-W42".
#   hint: count(df, epi_week) and which.max()
peak_week <- function(df) {
  NULL   # <- replace this line
}

# TODO 2: finish curve_for_state(). Keep only the rows of one state, count cases per epi_week,
#   and draw geom_col() bars. Put the state name in the title with labs(title = ...).
curve_for_state <- function(df, state_name) {
  NULL   # <- replace these lines
}


# ---- self-check: do not edit below this line ----
lagos <- safe(curve_for_state(linelist, "Lagos"))
check_that("the peak week of all cases is 2026-W42", safe(identical(peak_week(linelist), "2026-W42")))
check_that("the peak week of Borno is 2026-W40", safe(identical(peak_week(filter(linelist, state == "Borno")), "2026-W40")))
check_that("curve_for_state() returns a ggplot", safe(inherits(lagos, "ggplot")))
check_that("the title contains the state name (Lagos)", safe(grepl("Lagos", lagos$labels$title, fixed = TRUE)))
check_that("the tallest bar for Lagos is 31 cases", safe(max(layer_data(lagos)$y) == 31))
check_summary()
