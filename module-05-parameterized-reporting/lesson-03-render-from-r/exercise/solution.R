# exercise.R: make the Lagos report from R

library(here)
source(here("R", "render_helpers.R"))

path <- render_report("Lagos")
cat("Saved", path, "\n")
