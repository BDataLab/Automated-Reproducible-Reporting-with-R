# Exercise 2.1: SOLUTION

library(readr)
library(dplyr)
library(stringr)
library(here)
source(here("R", "course-check.R"))

# Helper for the self-check: a check that causes an error counts as "not yet".
safe <- function(expr) tryCatch(expr, error = function(e) FALSE)

clean_state <- function(x) {
  x |>
    str_squish() |>
    str_remove("(?i) *state$") |>
    str_to_title()
}

clean_sex <- function(x) {
  case_when(
    str_to_lower(str_squish(x)) %in% c("f", "female") ~ "Female",
    str_to_lower(str_squish(x)) %in% c("m", "male")   ~ "Male",
    TRUE ~ NA_character_)
}


# ---- self-check: do not edit below this line ----
w36 <- read_csv(here("data", "raw", "linelist_2026-W36.csv"), col_types = cols(.default = col_character()))
check_that("clean_state() fixes capitals, spaces and the word State",
           safe(identical(clean_state(c("KANO STATE", "borno", " rivers state ", "Lagos")), c("Kano", "Borno", "Rivers", "Lagos"))))
check_that("clean_sex() gives Female, Male or NA",
           safe(identical(clean_sex(c("F", "male", "Female", "m", "x", NA)), c("Female", "Male", "Female", "Male", NA, NA))))
check_that("on week W36: Kano has 18 rows and Rivers 10",
           safe(identical(as.integer(table(clean_state(w36$state))[c("Kano", "Rivers")]), c(18L, 10L))))
check_that("on week W36: 19 Female and 16 Male",
           safe(identical(as.integer(table(clean_sex(w36$sex))[c("Female", "Male")]), c(19L, 16L))))
check_summary()
