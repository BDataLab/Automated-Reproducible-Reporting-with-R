# Exercise 2.2: write your own reading functions

library(readr)
library(dplyr)
library(here)
source(here("R", "course-check.R"))

# Helper for the self-check: a check that causes an error counts as "not yet".
safe <- function(expr) tryCatch(expr, error = function(e) FALSE)

# TODO 1: finish week_file(). week_file("2026-W36") must give the path of
#   data/raw/linelist_2026-W36.csv   (hint: here() and paste0())
week_file <- function(week) {
  NULL   # <- replace this line
}

# TODO 2: finish read_raw_week(). It reads one raw file with every column as text,
#   and adds a first column called source_file holding the file name (hint: basename())
read_raw_week <- function(path) {
  NULL   # <- replace these lines
}


# ---- self-check: do not edit below this line ----
p   <- week_file("2026-W36")
w36 <- read_raw_week(p)
check_that("week_file() gives an existing path ending in data/raw/linelist_2026-W36.csv",
           safe(is.character(p) && grepl("data/raw/linelist_2026-W36[.]csv$", p) && file.exists(p)))
check_that("W36 has 35 rows and 10 columns",
           safe(is.data.frame(w36) && nrow(w36) == 35 && ncol(w36) == 10))
check_that("the first column is source_file",
           safe(names(w36)[1] == "source_file" && all(w36$source_file == "linelist_2026-W36.csv")))
check_that("every column is text",
           safe(is.data.frame(w36) && all(vapply(w36, is.character, TRUE))))
check_summary()
