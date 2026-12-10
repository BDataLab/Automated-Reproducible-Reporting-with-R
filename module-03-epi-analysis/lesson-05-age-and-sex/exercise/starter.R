# Exercise 3.5: age groups of your own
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

# TODO 1: finish add_age_group(). Use cut(age, breaks = ..., labels = ...)
#   hint: breaks = c(-Inf, 4, 14, 44, 64, Inf)  (a group includes its upper limit)
add_age_group <- function(df) {
  df   # <- replace this line
}

# TODO 2: percent_under_15(): percentage of cases with age < 15, rounded to 1 decimal
percent_under_15 <- function(df) {
  NULL   # <- replace this line
}


# ---- self-check: do not edit below this line ----
g <- safe(add_age_group(linelist))
check_that("there is an age_group column", safe("age_group" %in% names(g)))
check_that("the groups are in the right order", safe(identical(levels(g$age_group), c("0-4", "5-14", "15-44", "45-64", "65+"))))
check_that("counts per group: 19, 158, 478, 127, 65", safe(identical(as.integer(table(g$age_group)), c(19L, 158L, 478L, 127L, 65L))))
check_that("an age of exactly 4 is in 0-4 and 5 is in 5-14",
           safe({ t <- add_age_group(tibble(age = c(4, 5, 14, 15, 64, 65))); identical(as.character(t$age_group), c("0-4", "5-14", "5-14", "15-44", "45-64", "65+")) }))
check_that("20.9 percent of cases are under 15", safe(percent_under_15(linelist) == 20.9))
check_summary()
