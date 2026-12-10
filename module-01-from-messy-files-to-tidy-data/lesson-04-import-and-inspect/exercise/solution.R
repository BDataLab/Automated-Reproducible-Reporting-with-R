# Exercise 4: SOLUTION
library(readr)
library(dplyr)
library(here)
source(here("R", "course-check.R"))

w36 <- read_csv(here("data", "raw", "linelist_2026-W36.csv"),
                col_types = cols(.default = col_character()))
n_rows <- nrow(w36)
n_cols <- ncol(w36)
first_cols <- names(w36)[1:3]

check_that("w36 is a table (data frame)", is.data.frame(w36))
check_that("every column is text", is.data.frame(w36) && all(vapply(w36, is.character, TRUE)))
check_that("35 rows", identical(as.integer(n_rows), 35L))
check_that("9 columns", identical(as.integer(n_cols), 9L))
check_that("the first three column names are right", identical(first_cols, c("case_id", "report_date", "onset_date")))
check_summary()
