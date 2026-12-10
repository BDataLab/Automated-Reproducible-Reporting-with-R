# exercise.R: one report, chosen on the command line

library(here)
source(here("R", "render_helpers.R"))

# TODO: read the state from the command line (default "All") and render that report
render_report("Borno")
