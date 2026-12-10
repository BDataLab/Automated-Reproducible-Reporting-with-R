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
