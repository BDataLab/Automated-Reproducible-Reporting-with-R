# Exercise 2.7: set aside rows with an unknown state
# Needs R/clean_linelist.R from lesson 2.7 (or copy code/end/R/clean_linelist.R) and
# the week 47 file in data/raw (see the lesson).

library(readr)
library(dplyr)
library(here)
source(here("R", "course-check.R"))
source(here("R", "clean_linelist.R"))      # your functions (with the Niger-State fix from the lesson)

# Helper for the self-check: a check that causes an error counts as "not yet".
safe <- function(expr) tryCatch(expr, error = function(e) FALSE)

# Week 47 after cleaning, with two cases pretending to come from a state we do not know
w47 <- week_file("2026-W47") |> read_raw_week() |> clean_linelist()
w47$state[c(5, 6)] <- "Abuja"

# TODO 1: finish split_unknown_states(df). It returns a list with two tables:
#   good: the rows whose state is in valid_states
#   bad : the other rows (including a missing state)
#   hint: look at split_bad_rows() from the lesson
split_unknown_states <- function(df) {
  list(good = df, bad = df[0, ])   # <- replace these lines
}

parts <- split_unknown_states(w47)

# TODO 2: save the bad rows to output/rejected_states.csv (write_csv and here())


# ---- self-check: do not edit below this line ----
check_that("the 2 Abuja rows are set aside", safe(nrow(parts$bad) == 2 && all(parts$bad$state == "Abuja")))
check_that("the other rows are kept", safe(nrow(parts$good) == nrow(w47) - 2 && !any(parts$good$state == "Abuja")))
check_that("a row with a missing state is also set aside",
           safe(nrow(split_unknown_states(mutate(w47, state = replace(state, 1, NA)))$bad) == 3))
rejected <- here("output", "rejected_states.csv")
check_that("output/rejected_states.csv was saved with 2 rows",
           safe(file.exists(rejected) && nrow(read_csv(rejected, show_col_types = FALSE)) == 2))
check_summary()
