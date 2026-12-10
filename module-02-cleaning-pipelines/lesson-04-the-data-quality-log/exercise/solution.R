# Exercise 2.4: SOLUTION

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

dq_log <- dq_log |>
  mutate(problems = rowSums(pick(-c(source_file, rows_raw))))

worst_file <- dq_log$source_file[which.max(dq_log$problems)]

problem_totals <- colSums(select(dq_log, -c(source_file, rows_raw, problems)))

most_common <- names(which.max(problem_totals))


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
