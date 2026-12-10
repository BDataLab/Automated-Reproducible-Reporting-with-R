#@ lesson-04-import-and-inspect | step-01-libraries
# 01-clean.R
# Module 1 project: clean one week of the raw line list.
#
# SIMULATED DATA: state and LGA names are real places, but every case is invented.
# Run this file from your project folder (the one that contains data/ and scripts/).

library(readr)
library(dplyr)
library(stringr)
library(lubridate)
library(here)

week <- "2026-W40"   # the week we are cleaning

#@ lesson-04-import-and-inspect | step-02-import
# 1. IMPORT ----------------------------------------------------------------
# Read every column as text, so R does not guess wrongly.
raw <- read_csv(here("data", "raw", paste0("linelist_", week, ".csv")),
                col_types = cols(.default = col_character()))

#@ lesson-04-import-and-inspect | step-03-glimpse
glimpse(raw)
cat("Rows:", nrow(raw), " Columns:", ncol(raw), "\n")

#@ lesson-04-import-and-inspect | step-04-peek
raw |>
  select(case_id, report_date, state, age, sex, outcome) |>
  head(8)

#@ lesson-05-find-the-problems | step-01-count-state
# 2. INSPECT: look before you clean -----------------------------------------
count(raw, state)

#@ lesson-05-find-the-problems | step-02-count-sex
count(raw, sex)

#@ lesson-05-find-the-problems | step-03-outcome-status
count(raw, outcome)
count(raw, status)

#@ lesson-05-find-the-problems | step-04-ages
# Ages that are not plain numbers (blank, "unknown", ...)
raw |>
  filter(is.na(age) | !str_detect(age, "^[0-9]+$")) |>
  count(age)

# Ages that are numbers but impossible
raw |>
  mutate(age_number = suppressWarnings(as.numeric(age))) |>
  filter(age_number < 0 | age_number > 110) |>
  select(case_id, age)

#@ lesson-05-find-the-problems | step-05-dates
# Dates written day-first (29/09/2026) instead of year-first (2026-09-29)
raw |>
  filter(str_detect(onset_date, "/") | str_detect(report_date, "/")) |>
  select(case_id, report_date, onset_date) |>
  head(5)

#@ lesson-05-find-the-problems | step-06-duplicates
cat("Fully duplicated rows:", sum(duplicated(raw)), "\n")
cat("Repeated case IDs:   ", sum(duplicated(raw$case_id)), "\n")

#@ lesson-05-find-the-problems | step-07-notes
# Problems I noticed:
#   - state names written many ways (capitals, spaces, the word "State")
#   - sex coded as F, female, f, M, male, m
#   - some ages are blank or "unknown", and some are impossible
#   - some dates are day-first
#   - blank outcome and status values
#   - duplicated rows

#@ lesson-06-clean-states-and-sex | step-01-missing
# 3. CLEAN: one fix per step, check after each step -------------------------
# 3a. Blanks and the word "unknown" become real missing values (NA)
clean <- raw |>
  mutate(across(everything(), ~ str_squish(.x))) |>
  mutate(across(everything(), ~ na_if(.x, ""))) |>
  mutate(across(everything(), ~ na_if(.x, "unknown")))

count(clean, outcome)

#@ lesson-06-clean-states-and-sex | step-02-state
# 3b. State: remove the word "State", fix capitals
clean <- clean |>
  mutate(state = str_to_title(str_remove(state, "(?i) *state$")))

count(clean, state)

#@ lesson-06-clean-states-and-sex | step-03-sex
# 3c. Sex: F / female / f -> Female ; M / male / m -> Male
clean <- clean |>
  mutate(sex = case_when(
    str_to_lower(sex) %in% c("f", "female") ~ "Female",
    str_to_lower(sex) %in% c("m", "male")   ~ "Male",
    TRUE ~ NA_character_))

count(clean, sex)

#@ lesson-07-clean-dates-ages-duplicates | step-01-dates
# 3d. Dates: accept both 2026-09-29 and 29/09/2026
clean <- clean |>
  mutate(across(c(report_date, onset_date),
                ~ as_date(parse_date_time(.x, orders = c("Ymd", "dmY")))))

range(clean$report_date)

#@ lesson-07-clean-dates-ages-duplicates | step-02-age
# 3e. Age: a number; impossible values become missing
clean <- clean |>
  mutate(age = suppressWarnings(as.numeric(age)),
         age = if_else(age < 0 | age > 110, NA_real_, age))

summary(clean$age)

#@ lesson-07-clean-dates-ages-duplicates | step-03-duplicates
# 3f. Duplicates: keep one row per case
clean <- clean |>
  distinct(case_id, .keep_all = TRUE)

cat("Rows after removing duplicates:", nrow(clean), "\n")

#@ lesson-07-clean-dates-ages-duplicates | step-04-epi-week
# 3g. A new column: the reporting week
clean <- clean |>
  mutate(epi_week = format(report_date, "%G-W%V"), .before = report_date)

count(clean, epi_week)

#@ lesson-08-check-and-save | step-01-checks
# 4. CHECK: prove the data is clean -------------------------------------------
valid_states <- c("Borno", "Enugu", "Kano", "Lagos", "Niger", "Rivers")

stopifnot("case_id must be unique"        = !anyDuplicated(clean$case_id))
stopifnot("unknown state found"           = all(clean$state %in% valid_states))
stopifnot("sex must be Female, Male or NA" = all(clean$sex %in% c("Female", "Male", NA)))
stopifnot("age out of range"              = all(clean$age >= 0 & clean$age <= 110, na.rm = TRUE))
stopifnot("unparsed dates"                = !anyNA(clean$report_date) && !anyNA(clean$onset_date))
cat("All checks passed\n")

#@ lesson-08-check-and-save | step-02-save
# 5. SAVE ------------------------------------------------------------------------
dir.create(here("output"), showWarnings = FALSE)
write_csv(clean, here("output", paste0("linelist_", week, "_clean.csv")))
cat("Saved ", nrow(clean), " rows to output/linelist_", week, "_clean.csv\n", sep = "")

#@ lesson-08-check-and-save | step-03-one-pipeline
# 6. THE SAME THING AS ONE PIPELINE ------------------------------------------------
# Steps 3a to 3g written as a single chain. The result must be identical.
clean_one_pipeline <- raw |>
  mutate(across(everything(), ~ str_squish(.x))) |>
  mutate(across(everything(), ~ na_if(.x, ""))) |>
  mutate(across(everything(), ~ na_if(.x, "unknown"))) |>
  mutate(state = str_to_title(str_remove(state, "(?i) *state$"))) |>
  mutate(sex = case_when(
    str_to_lower(sex) %in% c("f", "female") ~ "Female",
    str_to_lower(sex) %in% c("m", "male")   ~ "Male",
    TRUE ~ NA_character_)) |>
  mutate(across(c(report_date, onset_date),
                ~ as_date(parse_date_time(.x, orders = c("Ymd", "dmY"))))) |>
  mutate(age = suppressWarnings(as.numeric(age)),
         age = if_else(age < 0 | age > 110, NA_real_, age)) |>
  distinct(case_id, .keep_all = TRUE) |>
  mutate(epi_week = format(report_date, "%G-W%V"), .before = report_date)

stopifnot("the one-pipeline version should match" = identical(clean, clean_one_pipeline))
cat("The one-pipeline version matches the step-by-step version.\n")
