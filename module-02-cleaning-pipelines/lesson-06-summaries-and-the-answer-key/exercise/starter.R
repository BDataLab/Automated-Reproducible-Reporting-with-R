# Exercise 2.6: summarise the summary

library(readr)
library(dplyr)
library(here)
source(here("R", "course-check.R"))

# Helper for the self-check: a check that causes an error counts as "not yet".
safe <- function(expr) tryCatch(expr, error = function(e) FALSE)

# The weekly summary: cases and deaths per week and state.
# (This is the answer key's file; your own output/weekly_summary.csv has the same numbers.)
weekly_summary <- read_csv(here("data", "clean", "weekly_summary.csv"), show_col_types = FALSE)

# TODO 1: state_totals: one row per state with the columns state, cases, deaths and cfr_pct.
#   Add up all weeks. cfr_pct = deaths / cases * 100, rounded to 1 decimal place.
#   Sort so that the state with the most cases comes first.
#   hint: group_by(state), summarise(), mutate(round(...)), arrange(desc(cases))
state_totals <- NULL

# TODO 2: busiest_week: the epi_week (text) with the most cases in all states together
busiest_week <- NULL


# ---- self-check: do not edit below this line ----
check_that("state_totals has one row per state, most cases first",
           safe(identical(state_totals$state, c("Borno", "Enugu", "Lagos", "Kano", "Niger", "Rivers"))))
check_that("cases per state: 276, 184, 140, 116, 86, 45",
           safe(identical(as.integer(state_totals$cases), c(276L, 184L, 140L, 116L, 86L, 45L))))
check_that("deaths per state: 6, 12, 10, 1, 1, 1",
           safe(identical(as.integer(state_totals$deaths), c(6L, 12L, 10L, 1L, 1L, 1L))))
check_that("cfr_pct (deaths / cases x 100, one decimal): 2.2, 6.5, 7.1, 0.9, 1.2, 2.2",
           safe(isTRUE(all.equal(as.numeric(state_totals$cfr_pct), c(2.2, 6.5, 7.1, 0.9, 1.2, 2.2)))))
check_that("the busiest week is 2026-W42", safe(identical(busiest_week, "2026-W42")))
check_summary()
