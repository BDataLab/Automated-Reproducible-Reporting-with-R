# Exercise 6: SOLUTION
library(readr)
library(dplyr)
library(stringr)
library(here)
source(here("R", "course-check.R"))

w36 <- read_csv(here("data", "raw", "linelist_2026-W36.csv"),
                col_types = cols(.default = col_character()))

clean <- w36 |>
  mutate(across(everything(), ~ str_squish(.x))) |>
  mutate(across(everything(), ~ na_if(.x, ""))) |>
  mutate(across(everything(), ~ na_if(.x, "unknown")))

clean <- clean |>
  mutate(state = str_to_title(str_remove(state, "(?i) *state$")))

clean <- clean |>
  mutate(sex = case_when(
    str_to_lower(sex) %in% c("f", "female") ~ "Female",
    str_to_lower(sex) %in% c("m", "male")   ~ "Male",
    TRUE ~ NA_character_))

st <- sort(table(clean$state), decreasing = TRUE)
check_that("only five clean state names remain", setequal(names(st), c("Borno", "Enugu", "Kano", "Niger", "Rivers")))
check_that("Kano has 18 rows and Rivers 10", identical(as.integer(st[c("Kano", "Rivers")]), c(18L, 10L)))
check_that("sex contains only Female and Male", all(clean$sex %in% c("Female", "Male")))
check_that("19 Female and 16 Male", identical(as.integer(table(clean$sex)[c("Female", "Male")]), c(19L, 16L)))
check_summary()
