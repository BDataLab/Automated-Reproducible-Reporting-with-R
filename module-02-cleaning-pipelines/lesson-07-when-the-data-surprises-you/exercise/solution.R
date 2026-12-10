# Exercise 2.7: SOLUTION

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

split_unknown_states <- function(df) {
  bad <- is.na(df$state) | !df$state %in% valid_states
  list(good = df[!bad, ], bad = df[bad, ])
}

parts <- split_unknown_states(w47)

dir.create(here("output"), showWarnings = FALSE)
write_csv(parts$bad, here("output", "rejected_states.csv"))


# ---- self-check: do not edit below this line ----
check_that("the 2 Abuja rows are set aside", safe(nrow(parts$bad) == 2 && all(parts$bad$state == "Abuja")))
check_that("the other rows are kept", safe(nrow(parts$good) == nrow(w47) - 2 && !any(parts$good$state == "Abuja")))
check_that("a row with a missing state is also set aside",
           safe(nrow(split_unknown_states(mutate(w47, state = replace(state, 1, NA)))$bad) == 3))
rejected <- here("output", "rejected_states.csv")
check_that("output/rejected_states.csv was saved with 2 rows",
           safe(file.exists(rejected) && nrow(read_csv(rejected, show_col_types = FALSE)) == 2))
check_summary()
