# Exercise 3.4: a CFR with its uncertainty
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

# TODO 1: finish cfr_ci(). Use binom.test(deaths, cases)$conf.int  (it gives proportions between 0 and 1)
cfr_ci <- function(deaths, cases) {
  NULL   # <- replace these lines
}

# TODO 2: finish intervals_overlap(). Two intervals overlap when a's lower is not above b's upper,
#   and b's lower is not above a's upper.
intervals_overlap <- function(a, b) {
  NULL   # <- replace this line
}


# ---- self-check: do not edit below this line ----
check_that("Borno: 6 deaths in 276 cases gives 2.2, 0.8 and 4.7", safe(identical(unname(cfr_ci(6, 276)), c(2.2, 0.8, 4.7))))
check_that("the result has the names cfr_pct, lower, upper", safe(identical(names(cfr_ci(6, 276)), c("cfr_pct", "lower", "upper"))))
check_that("all cases: 31 deaths in 847 gives 3.7, 2.5 and 5.2", safe(identical(unname(cfr_ci(31, 847)), c(3.7, 2.5, 5.2))))
check_that("Kano (1 death in 116) has a lower limit of 0 and an upper limit of 4.7", safe(identical(unname(cfr_ci(1, 116)), c(0.9, 0, 4.7))))
check_that("Lagos and Kano overlap", safe(isTRUE(intervals_overlap(cfr_ci(10, 140), cfr_ci(1, 116)))))
check_that("two clearly different intervals do not overlap", safe(isFALSE(intervals_overlap(c(cfr_pct = 1, lower = 0.5, upper = 2), c(cfr_pct = 6, lower = 5, upper = 7)))))
check_summary()
