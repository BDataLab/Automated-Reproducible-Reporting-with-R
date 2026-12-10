# Exercise 5: SOLUTION
library(readr)
library(dplyr)
library(stringr)
library(here)
source(here("R", "course-check.R"))

w41 <- read_csv(here("data", "raw", "linelist_2026-W41.csv"),
                col_types = cols(.default = col_character()))

n_state_spellings <- n_distinct(w41$state)
age_number        <- suppressWarnings(as.numeric(w41$age))
n_impossible_ages <- sum(age_number < 0 | age_number > 110, na.rm = TRUE)
n_dayfirst_rows   <- sum(str_detect(w41$onset_date, "/") | str_detect(w41$report_date, "/"), na.rm = TRUE)
n_duplicate_rows  <- sum(duplicated(w41))
n_blank_outcome   <- sum(is.na(w41$outcome))

check_that("9 different state spellings", identical(as.integer(n_state_spellings), 9L))
check_that("1 impossible age", identical(as.integer(n_impossible_ages), 1L))
check_that("12 rows with a day-first date", identical(as.integer(n_dayfirst_rows), 12L))
check_that("1 duplicated row", identical(as.integer(n_duplicate_rows), 1L))
check_that("2 blank outcomes", identical(as.integer(n_blank_outcome), 2L))
check_summary()
