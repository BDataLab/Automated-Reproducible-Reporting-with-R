# scripts/05-render-reports.R
# Render the situation report from R.

library(here)
source(here("R", "render_helpers.R"))

path <- render_report("Borno")
cat("Saved", path, "\n")
