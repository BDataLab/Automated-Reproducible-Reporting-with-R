# scripts/07-preflight.R
# Do on your own computer what GitHub will do, BEFORE you push.
#
# Usage:   Rscript scripts/07-preflight.R             (the latest week)
#          Rscript scripts/07-preflight.R 2026-W44    (as of that week)

library(here)
args <- commandArgs(trailingOnly = TRUE)
week <- if (length(args) >= 1) args[1] else character()

cat("1/3  Checking the workflow file\n")
res <- system2("Rscript", shQuote(here("scripts", "07-check-workflow.R")))
if (res != 0) stop("fix the workflow file first", call. = FALSE)

cat("2/3  Running the build, as the workflow does\n")
res <- system2("Rscript", c(shQuote(here("scripts", "06-build-site.R")), week))
if (res != 0) stop("the build failed: GitHub would show a red cross", call. = FALSE)
