# Exercise 5: find the problems in week 2026-W41
# This week was not used in the lesson. Inspect it like a detective, then record what you found.

library(readr)
library(dplyr)
library(stringr)
library(here)
source(here("R", "course-check.R"))

w41 <- read_csv(here("data", "raw", "linelist_2026-W41.csv"),
                col_types = cols(.default = col_character()))

# TODO 1: how many DIFFERENT spellings of the state names are there?
#   hint: n_distinct(w41$state), or count(w41, state) and count the rows
n_state_spellings <- NULL

# TODO 2: how many ages are impossible (below 0 or above 110)?
#   hint: as.numeric() makes ages into numbers; suppressWarnings() hides the warning about text like "unknown"
n_impossible_ages <- NULL

# TODO 3: how many rows have a day-first date (with a "/") in onset_date OR report_date?
#   hint: str_detect(w41$onset_date, "/") | str_detect(w41$report_date, "/"), then sum()
n_dayfirst_rows <- NULL

# TODO 4: how many rows are completely duplicated?
#   hint: sum(duplicated(w41))
n_duplicate_rows <- NULL

# TODO 5: how many rows have a blank (missing) outcome?
#   hint: sum(is.na(w41$outcome))
n_blank_outcome <- NULL


# ---- self-check: do not edit below this line ----
check_that("9 different state spellings", identical(as.integer(n_state_spellings), 9L))
check_that("1 impossible age", identical(as.integer(n_impossible_ages), 1L))
check_that("12 rows with a day-first date", identical(as.integer(n_dayfirst_rows), 12L))
check_that("1 duplicated row", identical(as.integer(n_duplicate_rows), 1L))
check_that("2 blank outcomes", identical(as.integer(n_blank_outcome), 2L))
check_summary()
