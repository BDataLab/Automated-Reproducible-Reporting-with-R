# scripts/06-build-site.R
# Build the whole website: the reports, the dashboard, the reports page, and a check.
#
# Usage:   Rscript scripts/06-build-site.R             (the last week in the data)
#          Rscript scripts/06-build-site.R 2026-W44    (as of that week)

library(here)
library(readr)
library(quarto)
source(here("R", "site_helpers.R"))

linelist <- read_csv(here("data", "clean", "linelist_clean.csv"), show_col_types = FALSE)
args     <- commandArgs(trailingOnly = TRUE)          # what you type after the file name
week_to  <- if (length(args) >= 1) args[1] else max(linelist$epi_week)
started  <- Sys.time()

cat("Making the reports for", week_to, "\n")
res <- system2("Rscript", c(shQuote(here("scripts", "05-render-reports.R")), week_to))
if (res != 0) cat("Some reports failed: they are left out of the list\n")

cat("Copying the PDFs into the site\n")
n_pdf <- copy_reports()

cat("Building the website\n")
quarto_render(here("site"), execute_params = list(week_to = week_to), quiet = TRUE)
write_nojekyll()

cat("Checking the links\n")
broken <- check_links()
if (nrow(broken) > 0) print(broken)

secs <- as.numeric(difftime(Sys.time(), started, units = "secs"))
cat(sprintf("\nSite for %s built in %.0f s: %d reports, %d broken links\n", week_to, secs, n_pdf, nrow(broken)))

# tell the computer whether it worked: 0 = fine, 1 = a link is broken
if (nrow(broken) > 0) quit(status = 1)
