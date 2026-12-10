#@ lesson-01-from-one-script-to-a-function | step-01-function | helpers | libs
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

#@ lesson-01-from-one-script-to-a-function | step-01-function | helpers | clean
# Clean a raw line list (every column read as text). Works for one week or many.
clean_linelist <- function(raw) {
  raw |>
    # blanks and the word "unknown" become real missing values (NA)
    mutate(across(everything(), ~ str_squish(.x))) |>
    mutate(across(everything(), ~ na_if(.x, ""))) |>
    mutate(across(everything(), ~ na_if(.x, "unknown"))) |>
    # state: remove the word "State", fix capitals
    mutate(state = str_to_title(str_remove(state, "(?i) *state$"))) |>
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
           age = if_else(age < 0 | age > 110, NA_real_, age)) |>
    # one row per case, and the reporting week
    distinct(case_id, .keep_all = TRUE) |>
    mutate(epi_week = format(report_date, "%G-W%V"), .before = report_date)
}

#@ lesson-01-from-one-script-to-a-function | step-02-use-it | pipeline | head
# 02-pipeline.R
# Module 2: read, clean, check and summarise the weekly line lists.
#
# SIMULATED DATA: state and LGA names are real places, but every case is invented.
# Run this file from your project folder (the one that contains data/, R/ and scripts/).

library(readr)
library(dplyr)
library(purrr)
library(here)

source(here("R", "clean_linelist.R"))

#@ lesson-01-from-one-script-to-a-function | step-02-use-it | pipeline | body
# 1. ONE WEEK, THE NEW WAY ----------------------------------------------------
week <- "2026-W40"
raw <- read_csv(here("data", "raw", paste0("linelist_", week, ".csv")),
                col_types = cols(.default = col_character()))
clean <- clean_linelist(raw)
cat("Rows after cleaning:", nrow(clean), "\n")

#@ lesson-01-from-one-script-to-a-function | step-03-compare-with-key | pipeline | compare
# Compare with the official answer key (data/clean)
key <- read_csv(here("data", "clean", "linelist_clean.csv"), show_col_types = FALSE) |>
  filter(epi_week == week)
stopifnot("same cases as the answer key" = setequal(clean$case_id, key$case_id))
cat("Matches the answer key for ", week, " (", nrow(key), " cases)\n", sep = "")

#@ lesson-01-from-one-script-to-a-function | step-04-argument | helpers | clean
# Clean a raw line list (every column read as text). Works for one week or many.
# max_age: ages above this number are treated as impossible (default 110).
clean_linelist <- function(raw, max_age = 110) {
  raw |>
    # blanks and the word "unknown" become real missing values (NA)
    mutate(across(everything(), ~ str_squish(.x))) |>
    mutate(across(everything(), ~ na_if(.x, ""))) |>
    mutate(across(everything(), ~ na_if(.x, "unknown"))) |>
    # state: remove the word "State", fix capitals
    mutate(state = str_to_title(str_remove(state, "(?i) *state$"))) |>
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

#@ lesson-01-from-one-script-to-a-function | step-04-argument | pipeline | argdemo
# An argument changes a rule without editing the function
strict <- clean_linelist(raw, max_age = 60)
cat("Missing ages: ", sum(is.na(clean$age)), " with max_age = 110, ",
    sum(is.na(strict$age)), " with max_age = 60\n", sep = "")

#@ lesson-02-read-weeks-with-a-function | step-01-read-function | helpers | reader
# Read one raw weekly file. Everything is read as text, and each row
# remembers which file it came from.
read_raw_week <- function(path) {
  read_csv(path, col_types = cols(.default = col_character())) |>
    mutate(source_file = basename(path), .before = 1)
}

#@ lesson-02-read-weeks-with-a-function | step-02-week-file | helpers | weekfile
# The path of the raw file for a week such as "2026-W40"
week_file <- function(week) {
  here("data", "raw", paste0("linelist_", week, ".csv"))
}

#@ lesson-02-read-weeks-with-a-function | step-03-short-pipeline | pipeline | body
# 1. ONE WEEK, WITH OUR OWN FUNCTIONS -----------------------------------------
week <- "2026-W40"
raw <- week_file(week) |> read_raw_week()
clean <- clean_linelist(raw)
cat("Rows after cleaning:", nrow(clean), "\n")

#@ lesson-03-all-weeks-in-one-run | step-01-list-files | pipeline | body
# 1. FIND THE FILES -------------------------------------------------------------
files <- list.files(here("data", "raw"), pattern = "^linelist_.*[.]csv$", full.names = TRUE)
cat("Files found:", length(files), "\n")

#@ lesson-03-all-weeks-in-one-run | step-01-list-files | pipeline | compare
#-

#@ lesson-03-all-weeks-in-one-run | step-01-list-files | pipeline | argdemo
#-

#@ lesson-03-all-weeks-in-one-run | step-02-read-all | pipeline | read
# 2. READ ALL WEEKS: a list with one table per file ---------------------------
raw_weeks <- map(files, read_raw_week)
names(raw_weeks) <- basename(files)
map_int(raw_weeks, nrow)

#@ lesson-03-all-weeks-in-one-run | step-03-combine-and-clean | pipeline | combine
# 3. COMBINE AND CLEAN -----------------------------------------------------------
raw_all <- list_rbind(raw_weeks)
linelist <- clean_linelist(raw_all)
cat("Raw rows:", nrow(raw_all), " Clean rows:", nrow(linelist), "\n")

#@ lesson-03-all-weeks-in-one-run | step-04-check-with-key | pipeline | keycheck
# Compare with the official answer key (it covers 2026-W35 to 2026-W46)
key <- read_csv(here("data", "clean", "linelist_clean.csv"), show_col_types = FALSE)
in_key <- filter(linelist, epi_week %in% unique(key$epi_week))
stopifnot("same cases as the answer key" = setequal(in_key$case_id, key$case_id))
cat("Matches the answer key: ", nrow(key), " cases in ", n_distinct(key$epi_week), " weeks\n", sep = "")

#@ lesson-04-the-data-quality-log | step-01-quality-function | helpers | valid
# The states we expect to see
valid_states <- c("Borno", "Enugu", "Kano", "Lagos", "Niger", "Rivers")

#@ lesson-04-the-data-quality-log | step-01-quality-function | helpers | qlog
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
    status_blank      = sum(is.na(raw$status) | raw$status == "")
  )
}

#@ lesson-04-the-data-quality-log | step-02-log-all-weeks | pipeline | dqlog
# 4. DATA-QUALITY LOG: what was wrong in each file ---------------------------------
dq_log <- list_rbind(map(raw_weeks, quality_log))
print(dq_log)

#@ lesson-04-the-data-quality-log | step-03-save-and-rank | pipeline | dqsave
dir.create(here("output"), showWarnings = FALSE)
write_csv(dq_log, here("output", "data_quality_log.csv"))

# Which files needed the most fixing?
dq_log |>
  mutate(problems = rowSums(pick(-c(source_file, rows_raw)))) |>
  arrange(desc(problems)) |>
  select(source_file, rows_raw, problems) |>
  head(3)

#@ lesson-05-checks-that-stop-the-pipeline | step-01-validate-function | helpers | validate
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
      paste0("onset date is after the report date in ", n_onset_late, " row(s)")
  )
  if (length(problems) > 0) {
    stop("Data checks failed:\n  - ", paste(problems, collapse = "\n  - "), call. = FALSE)
  }
  invisible(df)
}

#@ lesson-05-checks-that-stop-the-pipeline | step-02-use-the-guard | pipeline | validate
# 5. CHECK: stop the whole pipeline if the data are wrong ------------------------
linelist <- validate_linelist(linelist)
cat("All data checks passed\n")

#@ lesson-05-checks-that-stop-the-pipeline | step-03-test-the-guard | pipeline | guarddemo
# Test the guard on a deliberately broken copy (safe to delete later)
broken <- linelist
broken$state[1] <- "Kanoo"
broken$sex[2]   <- "X"
result <- try(validate_linelist(broken), silent = TRUE)
cat(conditionMessage(attr(result, "condition")), "\n")

#@ lesson-06-summaries-and-the-answer-key | step-01-weekly-summary | pipeline | summary
# 6. SUMMARISE: cases and deaths per week and state --------------------------------
weekly_summary <- linelist |>
  group_by(epi_week, state) |>
  summarise(cases = n(), deaths = sum(outcome == "Died", na.rm = TRUE), .groups = "drop")

weekly_summary |> filter(epi_week == "2026-W40")

#@ lesson-06-summaries-and-the-answer-key | step-02-compare-summary | pipeline | summarycheck
key_summary <- read_csv(here("data", "clean", "weekly_summary.csv"), show_col_types = FALSE)
ours <- weekly_summary |> filter(epi_week %in% unique(key_summary$epi_week))
stopifnot("weekly summary matches the answer key" =
            isTRUE(all.equal(as.data.frame(ours), as.data.frame(key_summary), check.attributes = FALSE)))
cat("The weekly summary matches the answer key (", nrow(key_summary), " rows)\n", sep = "")

#@ lesson-06-summaries-and-the-answer-key | step-03-save-everything | pipeline | save
# 7. SAVE ------------------------------------------------------------------------------
write_csv(linelist, here("output", "linelist_clean.csv"))
write_csv(weekly_summary, here("output", "weekly_summary.csv"))
cat("Pipeline done: ", nrow(linelist), " clean cases in ", n_distinct(linelist$epi_week),
    " weeks saved to output/\n", sep = "")

#@ lesson-07-when-the-data-surprises-you | step-01-fix-state-spelling | helpers | clean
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

#@ lesson-07-when-the-data-surprises-you | step-02-quarantine-bad-rows | helpers | quarantine
# Split rows that cannot be right (onset after the report date) from the rest.
split_bad_rows <- function(df) {
  bad <- !is.na(df$onset_date) & !is.na(df$report_date) & df$onset_date > df$report_date
  list(good = df[!bad, ], bad = df[bad, ])
}

#@ lesson-07-when-the-data-surprises-you | step-02-quarantine-bad-rows | pipeline | validate
# 5. CHECK: set aside impossible rows, then stop if anything else is wrong -----------
split <- split_bad_rows(linelist)
linelist <- split$good
if (nrow(split$bad) > 0) {
  write_csv(split$bad, here("output", "rejected_rows.csv"))
  cat(nrow(split$bad), "row(s) rejected: see output/rejected_rows.csv\n")
}
linelist <- validate_linelist(linelist)
cat("All data checks passed\n")
