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

# 1. FIND THE FILES -------------------------------------------------------------
files <- list.files(here("data", "raw"), pattern = "^linelist_.*[.]csv$", full.names = TRUE)
cat("Files found:", length(files), "\n")

# 2. READ ALL WEEKS: a list with one table per file ---------------------------
raw_weeks <- map(files, read_raw_week)
names(raw_weeks) <- basename(files)
map_int(raw_weeks, nrow)

# 3. COMBINE AND CLEAN -----------------------------------------------------------
raw_all <- list_rbind(raw_weeks)
linelist <- clean_linelist(raw_all)
cat("Raw rows:", nrow(raw_all), " Clean rows:", nrow(linelist), "\n")
