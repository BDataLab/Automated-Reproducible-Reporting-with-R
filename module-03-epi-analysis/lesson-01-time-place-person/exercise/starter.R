# Exercise 3.1: count cases your own way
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

# TODO 1: finish count_pct(). It counts cases for the columns given in `...`
#   and adds `percent` (cases / all cases * 100, rounded to 1 decimal).
#   hint: count(df, ..., name = "cases") then mutate()
count_pct <- function(df, ...) {
  df   # <- replace this line
}

# TODO 2: by_lga: cases per LGA, most cases first
by_lga <- NULL


# ---- self-check: do not edit below this line ----
check_that("count_pct() gives the columns cases and percent",
           safe(all(c("cases", "percent") %in% names(count_pct(linelist, state)))))
check_that("Borno: 276 cases, 32.6 percent",
           safe({ b <- count_pct(linelist, state); b$cases[b$state == "Borno"] == 276 && b$percent[b$state == "Borno"] == 32.6 }))
check_that("it works with another column too (Female: 448 cases, 52.9 percent)",
           safe({ s <- count_pct(linelist, sex); s$cases[s$sex == "Female"] == 448 && s$percent[s$sex == "Female"] == 52.9 }))
check_that("by_lga has Maiduguri first, with 117 cases (13.8 percent)",
           safe(by_lga$lga[1] == "Maiduguri" && by_lga$cases[1] == 117 && by_lga$percent[1] == 13.8))
check_summary()
