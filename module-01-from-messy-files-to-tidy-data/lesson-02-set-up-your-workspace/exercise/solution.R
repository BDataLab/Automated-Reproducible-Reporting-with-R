# Exercise 2: SOLUTION
library(here)
source(here("R", "course-check.R"))

root    <- here()
n_files <- length(list.files(here("data", "raw"), pattern = "csv$"))
dir.create(here("notes"), showWarnings = FALSE)

check_that("root is a folder that contains the .here file", !is.null(root) && file.exists(file.path(root, ".here")))
check_that("you found 12 raw data files", identical(as.integer(n_files), 12L))
check_that("the notes folder exists", dir.exists(here("notes")))
check_summary()
