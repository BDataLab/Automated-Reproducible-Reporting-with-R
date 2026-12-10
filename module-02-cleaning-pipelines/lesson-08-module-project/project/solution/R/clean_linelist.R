# clean_linelist.R
# Reusable functions for the cleaning pipeline (Module 2).
#
# SIMULATED DATA: state and LGA names are real places, but every case is invented.
# This file only DEFINES functions. Load it with:  source(here("R", "clean_linelist.R"))

library(readr)
library(dplyr)
library(stringr)
library(lubridate)
library(here)

# Clean a raw line list (every column read as text). Works for one week or many.
# max_age: ages above this number are treated as impossible (default 110).
clean_linelist <- function(raw, max_age = 110) {
  raw |>
    # blanks and the word "unknown" become real missing values (NA)
    mutate(across(everything(), ~ str_squish(.x))) |>
    mutate(across(everything(), ~ na_if(.x, ""))) |>
    mutate(across(everything(), ~ na_if(.x, "unknown"))) |>
    # state: remove the word "State" (also "Niger-State"), fix capitals
    mutate(state = str_to_title(str_remove(state, "(?i)[ -]*state$"))) |>
    # sex: F / female / f -> Female ; M / male / m -> Male
    mutate(sex = case_when(
      str_to_lower(sex) %in% c("f", "female") ~ "Female",
      str_to_lower(sex) %in% c("m", "male")   ~ "Male",
      TRUE ~ NA_character_)) |>
    # dates: accept 2026-09-29 and 29/09/2026
    mutate(across(c(report_date, onset_date),
                  ~ as_date(parse_date_time(.x, orders = c("Ymd", "dmY"))))) |>
    # age: a number; impossible values become missing
    mutate(age = suppressWarnings(as.numeric(age)),
           age = if_else(age < 0 | age > max_age, NA_real_, age)) |>
    # one row per case, and the reporting week
    distinct(case_id, .keep_all = TRUE) |>
    mutate(epi_week = format(report_date, "%G-W%V"), .before = report_date)
}

# Read one raw weekly file. Everything is read as text, and each row
# remembers which file it came from.
read_raw_week <- function(path) {
  read_csv(path, col_types = cols(.default = col_character())) |>
    mutate(source_file = basename(path), .before = 1)
}

# The path of the raw file for a week such as "2026-W40"
week_file <- function(week) {
  here("data", "raw", paste0("linelist_", week, ".csv"))
}

# The states we expect to see
valid_states <- c("Borno", "Enugu", "Kano", "Lagos", "Niger", "Rivers")

# Count the data problems in a RAW file, so we keep a record of what we fixed.
quality_log <- function(raw) {
  age_number <- suppressWarnings(as.numeric(raw$age))
  tibble(
    source_file       = first(raw$source_file),
    rows_raw          = nrow(raw),
    duplicate_cases   = nrow(raw) - n_distinct(raw$case_id),
    state_names_fixed = sum(!is.na(raw$state) & !raw$state %in% valid_states),
    sex_recoded       = sum(!is.na(raw$sex) & !raw$sex %in% c("Female", "Male")),
    dates_day_first   = sum(str_detect(raw$onset_date, "/") | str_detect(raw$report_date, "/"), na.rm = TRUE),
    age_missing       = sum(is.na(age_number)),
    age_impossible    = sum(!is.na(age_number) & (age_number < 0 | age_number > 110)),
    outcome_blank     = sum(is.na(raw$outcome) | raw$outcome == ""),
    status_blank      = sum(is.na(raw$status) | raw$status == ""),
    lga_blank         = sum(is.na(raw$lga) | raw$lga == "")
  )
}

# Check a CLEAN line list. Collects every problem it finds, then stops once,
# with a clear message. Returns the data unchanged if everything is fine.
validate_linelist <- function(df, max_age = 110) {
  unknown_states <- sort(unique(df$state[is.na(df$state) | !df$state %in% valid_states]))
  n_onset_late   <- sum(df$onset_date > df$report_date, na.rm = TRUE)
  problems <- c(
    if (anyDuplicated(df$case_id) > 0)
      "case_id is not unique",
    if (length(unknown_states) > 0)
      paste0("unknown state: ", paste(unknown_states, collapse = ", ")),
    if (!all(df$sex %in% c("Female", "Male", NA)))
      "sex is not Female, Male or NA",
    if (any(df$age < 0 | df$age > max_age, na.rm = TRUE))
      "age out of range",
    if (anyNA(df$report_date) || anyNA(df$onset_date))
      "some dates could not be read",
    if (n_onset_late > 0)
      paste0("onset date is after the report date in ", n_onset_late, " row(s)"),
    if (any(is.na(df$epi_week) | !str_detect(df$epi_week, "^[0-9]{4}-W[0-9]{2}$")))
      "epi_week is missing or not like 2026-W40"
  )
  if (length(problems) > 0) {
    stop("Data checks failed:\n  - ", paste(problems, collapse = "\n  - "), call. = FALSE)
  }
  invisible(df)
}

# Split rows that cannot be right (onset after the report date) from the rest.
split_bad_rows <- function(df) {
  bad <- !is.na(df$onset_date) & !is.na(df$report_date) & df$onset_date > df$report_date
  list(good = df[!bad, ], bad = df[bad, ])
}
