# exercise.R: one report, chosen on the command line

library(here)
source(here("R", "render_helpers.R"))

args  <- commandArgs(trailingOnly = TRUE)
state <- if (length(args) >= 1) args[1] else "All"
render_report(state)
