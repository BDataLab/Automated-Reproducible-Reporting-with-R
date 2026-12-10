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

