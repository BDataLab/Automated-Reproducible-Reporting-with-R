# scripts/07-step-summary.R
# Write a short summary of the build as Markdown. On GitHub it is shown on the page of the run.
#
# Usage:   Rscript scripts/07-step-summary.R >> "$GITHUB_STEP_SUMMARY"

library(here)
library(readr)

manifest_file <- here("output", "reports", "manifest.csv")

cat("## Weekly site build\n\n")
if (!file.exists(manifest_file)) {
  cat("No manifest found: the reports were not made.\n")
} else {
  m <- read_csv(manifest_file, show_col_types = FALSE)
  cat(sprintf("**%d reports** for %s: %d ok, %d failed.\n\n", nrow(m), m$week_to[1], sum(m$status == "ok"), sum(m$status != "ok")))
  cat("| Area | Status | Seconds |\n|:-----|:-------|--------:|\n")
  cat(sprintf("| %s | %s | %.1f |", m$state, m$status, m$seconds), sep = "\n")
  cat("\n")
}
