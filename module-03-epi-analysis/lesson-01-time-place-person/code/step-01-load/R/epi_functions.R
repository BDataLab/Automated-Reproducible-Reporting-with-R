# epi_functions.R
# Reusable functions for the epi analysis (Module 3).
#
# SIMULATED DATA: state and LGA names are real places, but every case is invented.
# This file only DEFINES functions. Load it with:  source(here("R", "epi_functions.R"))

library(readr)
library(dplyr)
library(tidyr)
library(purrr)
library(ggplot2)
library(here)

# BDL colours, used in every chart
bdl_teal  <- "#034E54"
bdl_coral <- "#FA7D6B"
