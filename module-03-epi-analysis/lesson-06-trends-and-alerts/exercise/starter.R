# Exercise 3.6: moving average and percent change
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

# TODO 1: finish three_week_avg(). hint: lag(x) and lag(x, 2) from dplyr
three_week_avg <- function(x) {
  NULL   # <- replace this line
}

# TODO 2: finish pct_change(): (x / lag(x) - 1) * 100
pct_change <- function(x) {
  NULL   # <- replace this line
}

# TODO 3: highest_avg: the highest 3-week average of the weekly case counts (a number)
weekly <- count(linelist, epi_week, name = "cases")
highest_avg <- NULL


# ---- self-check: do not edit below this line ----
check_that("three_week_avg(c(10, 20, 30, 40)) is NA, NA, 20, 30", safe(identical(three_week_avg(c(10, 20, 30, 40)), c(NA, NA, 20, 30))))
check_that("pct_change(c(10, 20, 30, 40)) is NA, 100, 50, 33.3", safe(identical(pct_change(c(10, 20, 30, 40)), c(NA, 100, 50, 33.3))))
check_that("the 3-week average is rounded to one decimal", safe(three_week_avg(c(1, 2, 2))[3] == 1.7))
check_that("the highest 3-week average in the real data is 95.7", safe(highest_avg == 95.7))
check_summary()
