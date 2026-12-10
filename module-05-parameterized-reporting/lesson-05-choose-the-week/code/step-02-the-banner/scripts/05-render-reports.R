# scripts/05-render-reports.R
# Render the situation report for every state and for the whole country.

library(here)
library(readr)
library(purrr)
source(here("R", "render_helpers.R"))

linelist <- read_csv(here("data", "clean", "linelist_clean.csv"), show_col_types = FALSE)
states   <- c("All", sort(unique(linelist$state)))

results <- map(states, render_report, week_to = "2026-W44") |> list_rbind()
print(results)
