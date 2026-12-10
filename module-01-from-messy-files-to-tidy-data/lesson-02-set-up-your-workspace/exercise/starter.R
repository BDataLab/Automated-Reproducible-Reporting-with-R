# Exercise 2: prove your workspace works
# Fill in the three TODOs, then run the whole file. The ticks at the bottom tell you how you did.

library(here)
source(here("R", "course-check.R"))

# TODO 1: store your project root folder in `root`
#   hint: the function here() with nothing inside the brackets
root <- NULL

# TODO 2: count the raw data files (the CSV files in data/raw) and store the number in `n_files`
#   hint: list.files(here("data", "raw"), pattern = "csv$") gives the file names; length() counts them
n_files <- NULL

# TODO 3: create a new folder called "notes" inside your project
#   hint: dir.create(here("notes"))


# ---- self-check: do not edit below this line ----
check_that("root is a folder that contains the .here file", !is.null(root) && file.exists(file.path(root, ".here")))
check_that("you found 12 raw data files", identical(as.integer(n_files), 12L))
check_that("the notes folder exists", dir.exists(here("notes")))
check_summary()
