# Exercise 7: finish cleaning week 2026-W41
# The import, missing values, state and sex are done for you. Write the last four steps.

library(readr)
library(dplyr)
library(stringr)
library(lubridate)
library(here)
source(here("R", "course-check.R"))

w41 <- read_csv(here("data", "raw", "linelist_2026-W41.csv"),
                col_types = cols(.default = col_character()))

clean <- w41 |>
  mutate(across(everything(), ~ str_squish(.x))) |>
  mutate(across(everything(), ~ na_if(.x, ""))) |>
  mutate(across(everything(), ~ na_if(.x, "unknown"))) |>
  mutate(state = str_to_title(str_remove(state, "(?i) *state$"))) |>
  mutate(sex = case_when(
    str_to_lower(sex) %in% c("f", "female") ~ "Female",
    str_to_lower(sex) %in% c("m", "male")   ~ "Male",
    TRUE ~ NA_character_))

# TODO 1: turn report_date and onset_date into real dates (both formats appear)
# TODO 2: turn age into a number; impossible ages (below 0 or above 110) become NA
# TODO 3: keep one row per case_id
# TODO 4: add an epi_week column, for example "2026-W41", made from report_date
#   hint for all four: step-01 to step-04 in the lesson's code folder


# ---- self-check: do not edit below this line ----
check_that("report_date is a real date", inherits(clean$report_date, "Date"))
check_that("onset_date is a real date", inherits(clean$onset_date, "Date"))
check_that("no missing dates", !anyNA(clean$report_date) && !anyNA(clean$onset_date))
check_that("age is a number", is.numeric(clean$age))
check_that("no impossible ages remain", all(clean$age >= 0 & clean$age <= 110, na.rm = TRUE))
check_that("6 missing ages", sum(is.na(clean$age)) == 6)
check_that("87 rows after removing the duplicate", nrow(clean) == 87)
check_that("epi_week is 2026-W41 for every row", "epi_week" %in% names(clean) && all(clean$epi_week == "2026-W41"))
check_summary()
