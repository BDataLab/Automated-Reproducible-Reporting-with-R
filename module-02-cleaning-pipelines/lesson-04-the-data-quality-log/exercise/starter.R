# Exercise 2.4: read your own data-quality log
# Needs R/clean_linelist.R from the lessons (or copy code/end/R/clean_linelist.R from lesson 2.4).

library(readr)
library(dplyr)
library(purrr)
library(here)
source(here("R", "course-check.R"))
source(here("R", "clean_linelist.R"))      # your functions, including quality_log()

# Helper for the self-check: a check that causes an error counts as "not yet".
safe <- function(expr) tryCatch(expr, error = function(e) FALSE)

files    <- list.files(here("data", "raw"), pattern = "^linelist_.*[.]csv$", full.names = TRUE)
raw_weeks <- map(files, read_raw_week)
dq_log   <- list_rbind(map(raw_weeks, quality_log))      # one row per file

# TODO 1: add a column called problems to dq_log: the sum of all the problem counts in each row
#   (every column except source_file and rows_raw).  hint: rowSums(pick(-c(source_file, rows_raw)))
# dq_log <- dq_log |> mutate(...)

# TODO 2: worst_file: the name of the file with the most problems
worst_file <- NULL

# TODO 3: problem_totals: a NAMED vector with the total of each problem type over all files
#   (8 problem types; do not include source_file, rows_raw or problems).  hint: colSums()
problem_totals <- NULL

# TODO 4: most_common: the name of the most common problem type
most_common <- NULL


# ---- self-check: do not edit below this line ----
check_that("dq_log has a problems column",
           safe("problems" %in% names(dq_log)))
check_that("W40 has 73 problems and W42 has 72",
           safe(identical(as.numeric(dq_log$problems[dq_log$source_file %in% c("linelist_2026-W40.csv", "linelist_2026-W42.csv")]), c(73, 72))))
check_that("the worst file is linelist_2026-W40.csv",
           safe(identical(worst_file, "linelist_2026-W40.csv")))
check_that("problem_totals has 8 entries, with 14 duplicate cases and 267 sex values recoded",
           safe(length(problem_totals) == 8 && problem_totals[["duplicate_cases"]] == 14 && problem_totals[["sex_recoded"]] == 267))
check_that("the most common problem is sex_recoded",
           safe(identical(most_common, "sex_recoded")))
check_summary()
