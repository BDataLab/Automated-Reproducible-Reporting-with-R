# scripts/05-render-reports.R
# Render the situation report for every state and for the whole country.

library(here)
library(readr)
library(purrr)
source(here("R", "render_helpers.R"))

linelist <- read_csv(here("data", "clean", "linelist_clean.csv"), show_col_types = FALSE)
states   <- c("All", sort(unique(linelist$state)))

walk(states, render_report)
cat("Rendered", length(states), "reports\n")
