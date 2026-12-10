# site_helpers.R
# Small helpers that build and check the website. Used by site/reports.qmd and scripts/06-build-site.R.
#
# SIMULATED DATA: state and LGA names are real places, but every case is invented.

library(here)
library(readr)
library(dplyr)
library(stringr)

# copy the PDFs the reports script made into the site, so the links work. Returns how many.
copy_reports <- function(from = here("output", "reports"), to = here("site", "reports")) {
  dir.create(to, recursive = TRUE, showWarnings = FALSE)
  unlink(list.files(to, pattern = "[.]pdf$", full.names = TRUE))      # no old reports left behind
  pdfs <- list.files(from, pattern = "[.]pdf$", full.names = TRUE)
  file.copy(pdfs, to)
  length(pdfs)
}

# a Markdown table of links, one row per report that worked
reports_table <- function(manifest) {
  ok   <- manifest[manifest$status == "ok", ]
  rows <- sprintf("| %s | %s | [PDF](reports/%s) |", ok$state, ok$week_to, ok$file)
  c("| Area | Last week | Report |", "|:-----|:----------|:-------|", rows)
}

# a ".nojekyll" file tells GitHub Pages to publish the folder exactly as it is
write_nojekyll <- function(dir = here("docs")) {
  invisible(file.create(file.path(dir, ".nojekyll")))
}
