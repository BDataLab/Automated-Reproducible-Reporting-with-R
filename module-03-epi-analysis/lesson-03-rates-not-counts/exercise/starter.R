# Exercise 3.3: rates for the latest week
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

# TODO 1: finish per_100k()
per_100k <- function(cases, population) {
  NULL   # <- replace this line
}

# TODO 2: latest_rates. Steps (hints):
#   latest <- max(linelist$epi_week)
#   count the cases of that week per state, join to population, replace missing cases by 0
#   (left_join from `population` so that states with no cases stay; then tidyr::replace_na())
latest_rates <- NULL


# ---- self-check: do not edit below this line ----
check_that("per_100k(276, 4171104) is 6.6", safe(per_100k(276, 4171104) == 6.6))
check_that("per_100k() works on whole columns", safe(identical(per_100k(c(276, 45), c(4171104, 5198716)), c(6.6, 0.9))))
check_that("latest_rates has all 6 states", safe(nrow(latest_rates) == 6 && setequal(latest_rates$state, population$state)))
check_that("Niger had 28 cases in the latest week, a rate of 0.7", safe({ n <- latest_rates[latest_rates$state == "Niger", ]; n$cases == 28 && n$rate == 0.7 }))
check_that("Kano shows 0 cases, not a missing row", safe(latest_rates$cases[latest_rates$state == "Kano"] == 0))
check_that("the table starts with Niger (most cases)", safe(latest_rates$state[1] == "Niger"))
check_summary()
