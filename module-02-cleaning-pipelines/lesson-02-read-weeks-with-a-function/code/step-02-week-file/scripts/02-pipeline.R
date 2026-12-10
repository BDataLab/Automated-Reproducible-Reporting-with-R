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

# 1. ONE WEEK, THE NEW WAY ----------------------------------------------------
week <- "2026-W40"
raw <- read_csv(here("data", "raw", paste0("linelist_", week, ".csv")),
                col_types = cols(.default = col_character()))
clean <- clean_linelist(raw)
cat("Rows after cleaning:", nrow(clean), "\n")

# Compare with the official answer key (data/clean)
key <- read_csv(here("data", "clean", "linelist_clean.csv"), show_col_types = FALSE) |>
  filter(epi_week == week)
stopifnot("same cases as the answer key" = setequal(clean$case_id, key$case_id))
cat("Matches the answer key for ", week, " (", nrow(key), " cases)\n", sep = "")

# An argument changes a rule without editing the function
strict <- clean_linelist(raw, max_age = 60)
cat("Missing ages: ", sum(is.na(clean$age)), " with max_age = 110, ",
    sum(is.na(strict$age)), " with max_age = 60\n", sep = "")
