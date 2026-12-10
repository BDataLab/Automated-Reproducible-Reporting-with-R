# Exercise 2.3: all weeks in one run
# Needs R/clean_linelist.R from the lessons (or copy code/end/R/clean_linelist.R from lesson 2.3).

library(readr)
library(dplyr)
library(purrr)
library(here)
source(here("R", "course-check.R"))
source(here("R", "clean_linelist.R"))      # your functions from lessons 2.1 and 2.2

# Helper for the self-check: a check that causes an error counts as "not yet".
safe <- function(expr) tryCatch(expr, error = function(e) FALSE)

# TODO 1: files: the paths of all raw weekly files (list.files() with a pattern)
files <- character()

# TODO 2: raw_weeks: a list with one raw table per file (map() and read_raw_week)
raw_weeks <- list()

# TODO 3: rows_per_file: a NAMED integer vector: the number of raw rows in each file
#   (hint: map_int(raw_weeks, nrow), then names() <- basename(files))
rows_per_file <- integer()

# TODO 4: linelist: all weeks combined (list_rbind) and cleaned (clean_linelist)
linelist <- NULL


# ---- self-check: do not edit below this line ----
check_that("12 raw files were found", safe(length(files) == 12))
check_that("there are 861 raw rows in total", safe(sum(rows_per_file) == 861))
check_that("the biggest file is linelist_2026-W42.csv (107 rows)",
           safe(names(which.max(rows_per_file)) == "linelist_2026-W42.csv" && max(rows_per_file) == 107))
check_that("847 clean cases remain after cleaning and removing duplicates", safe(nrow(linelist) == 847))
check_that("cases per state: Borno 276, Enugu 184, Kano 116, Lagos 140, Niger 86, Rivers 45",
           safe(identical(as.integer(table(linelist$state)[c("Borno", "Enugu", "Kano", "Lagos", "Niger", "Rivers")]), c(276L, 184L, 116L, 140L, 86L, 45L))))
check_summary()
