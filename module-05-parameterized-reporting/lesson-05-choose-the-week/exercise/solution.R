# exercise.R: reports as of an earlier week

library(here)
source(here("R", "render_helpers.R"))

render_report("Lagos", week_to = "2026-W40")
render_report("All",   week_to = "2026-W40")
