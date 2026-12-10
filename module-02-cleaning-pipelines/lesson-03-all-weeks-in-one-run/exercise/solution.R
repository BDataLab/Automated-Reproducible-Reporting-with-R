# Exercise 2.3: SOLUTION

library(readr)
library(dplyr)
library(purrr)
library(here)
source(here("R", "course-check.R"))
source(here("R", "clean_linelist.R"))      # your functions from lessons 2.1 and 2.2

# Helper for the self-check: a check that causes an error counts as "not yet".
safe <- function(expr) tryCatch(expr, error = function(e) FALSE)

files <- list.files(here("data", "raw"), pattern = "^linelist_.*[.]csv$", full.names = TRUE)

raw_weeks <- map(files, read_raw_week)

rows_per_file <- map_int(raw_weeks, nrow)
names(rows_per_file) <- basename(files)

linelist <- raw_weeks |>
  list_rbind() |>
  clean_linelist()


# ---- self-check: do not edit below this line ----
check_that("12 raw files were found", safe(length(files) == 12))
check_that("there are 861 raw rows in total", safe(sum(rows_per_file) == 861))
check_that("the biggest file is linelist_2026-W42.csv (107 rows)",
           safe(names(which.max(rows_per_file)) == "linelist_2026-W42.csv" && max(rows_per_file) == 107))
check_that("847 clean cases remain after cleaning and removing duplicates", safe(nrow(linelist) == 847))
check_that("cases per state: Borno 276, Enugu 184, Kano 116, Lagos 140, Niger 86, Rivers 45",
           safe(identical(as.integer(table(linelist$state)[c("Borno", "Enugu", "Kano", "Lagos", "Niger", "Rivers")]), c(276L, 184L, 116L, 140L, 86L, 45L))))
check_summary()
