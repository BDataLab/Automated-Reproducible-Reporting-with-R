# Exercise 3.7: SOLUTION

library(readr)
library(dplyr)
library(ggplot2)
library(here)
source(here("R", "course-check.R"))
source(here("R", "epi_functions.R"))      # your functions from the lessons (bdl_teal, count_pct, ...)

safe <- function(expr) tryCatch(expr, error = function(e) FALSE)

linelist   <- read_csv(here("data", "clean", "linelist_clean.csv"), show_col_types = FALSE)
population <- read_csv(here("data", "reference", "population.csv"), show_col_types = FALSE)

sentence_top_state <- function(df) {
  top <- count(df, state, sort = TRUE)[1, ]
  sprintf("%s reported the most cases: %d of %d (%.1f%%).", top$state, top$n, nrow(df), top$n / nrow(df) * 100)
}

sentence_cfr <- function(df) {
  deaths <- sum(df$outcome == "Died", na.rm = TRUE)
  sprintf("Overall, %d of %d cases died (CFR %.1f%%).", deaths, nrow(df), deaths / nrow(df) * 100)
}


# ---- self-check: do not edit below this line ----
check_that("sentence_top_state() gives the exact sentence",
           safe(identical(sentence_top_state(linelist), "Borno reported the most cases: 276 of 847 (32.6%).")))
check_that("sentence_cfr() gives the exact sentence",
           safe(identical(sentence_cfr(linelist), "Overall, 31 of 847 cases died (CFR 3.7%).")))
check_that("the sentences change with the data (Lagos only: 140 of 140)",
           safe(grepl("Lagos reported the most cases: 140 of 140 (100.0%).", sentence_top_state(filter(linelist, state == "Lagos")), fixed = TRUE)))
check_that("deaths are counted from the data (Lagos only: 10 of 140, 7.1%)",
           safe(identical(sentence_cfr(filter(linelist, state == "Lagos")), "Overall, 10 of 140 cases died (CFR 7.1%).")))
check_summary()
