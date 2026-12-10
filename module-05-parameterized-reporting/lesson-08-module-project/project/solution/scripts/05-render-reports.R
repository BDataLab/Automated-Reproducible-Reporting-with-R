# scripts/05-render-reports.R
# Render the situation report for every state and for the whole country.
#
# Usage:   Rscript scripts/05-render-reports.R             (the last week in the data)
#          Rscript scripts/05-render-reports.R 2026-W44    (as of that week)

library(here)
library(readr)
library(purrr)
library(tibble)
source(here("R", "render_helpers.R"))

linelist <- read_csv(here("data", "clean", "linelist_clean.csv"), show_col_types = FALSE)
args     <- commandArgs(trailingOnly = TRUE)          # what you type after the file name
week_to  <- if (length(args) >= 1) args[1] else max(linelist$epi_week)
states   <- c("All", sort(unique(linelist$state)))
started  <- Sys.time()

# one row per report to make: its state and its last week
to_make <- tibble(state = states, week_to = week_to, top_n = 3)
results <- pmap(to_make, render_report) |> list_rbind()

# a list of what was made: one row per report
write_csv(results, here("output", "reports", "manifest.csv"))

n_ok   <- sum(results$status == "ok")
n_bad  <- sum(results$status != "ok")
secs   <- as.numeric(difftime(Sys.time(), started, units = "secs"))
cat(sprintf("\nRendered %d reports for %s in %.0f s: %d ok, %d failed\n", nrow(results), week_to, secs, n_ok, n_bad))

# tell the computer (and later GitHub Actions) whether it worked: 0 = fine, 1 = something failed
if (n_bad > 0) quit(status = 1)
