# Exercise 4: import a different week
# Week 2026-W36 is a small file. Import it the same way as W40, then answer three questions.

library(readr)
library(dplyr)
library(here)
source(here("R", "course-check.R"))

# TODO 1: read data/raw/linelist_2026-W36.csv, with every column as text. Store it in `w36`.
#   hint: copy the read_csv() call from step-02-import.R and change the file name
w36 <- NULL

# TODO 2: how many rows and how many columns does it have?
#   hint: nrow() and ncol()
n_rows <- NULL
n_cols <- NULL

# TODO 3: what are the names of the FIRST THREE columns? Store them as a character vector.
#   hint: names(w36) gives all the names; [1:3] takes the first three
first_cols <- NULL


# ---- self-check: do not edit below this line ----
check_that("w36 is a table (data frame)", is.data.frame(w36))
check_that("every column is text", is.data.frame(w36) && all(vapply(w36, is.character, TRUE)))
check_that("35 rows", identical(as.integer(n_rows), 35L))
check_that("9 columns", identical(as.integer(n_cols), 9L))
check_that("the first three column names are right", identical(first_cols, c("case_id", "report_date", "onset_date")))
check_summary()
