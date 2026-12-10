# check-project.R: checks your Module 6 project.
# Run it from your project folder:   Rscript scripts/check-project.R   (about 2 minutes: it builds the whole site)

library(here)
source(here("R", "course-check.R"))

read <- function(f) if (file.exists(f)) paste(readLines(f, warn = FALSE, encoding = "UTF-8"), collapse = "\n") else ""
flat <- function(f) gsub("\\s+", " ", read(f))
qmd  <- read(here("site", "index.qmd"))

cat("\nThe dashboard file\n")
check_that("site/index.qmd uses latest_week_signal()", grepl("latest_week_signal(", qmd, fixed = TRUE))
check_that("site/index.qmd has a page called Signals (a line that starts with '# Signals')", grepl("(^|\n)# Signals", qmd))

cat("\nThe build\n")
unlink(here("docs"), recursive = TRUE)
out <- suppressWarnings(system2("Rscript", shQuote(here("scripts", "06-build-site.R")), stdout = TRUE, stderr = TRUE))
check_that("scripts/06-build-site.R runs with exit status 0", is.null(attr(out, "status")))
check_that("the last line says: 7 reports, 0 broken links", any(grepl("7 reports, 0 broken links", out, fixed = TRUE)))

cat("\nThe website\n")
page <- flat(here("docs", "index.html"))
check_that("docs/index.html has a Signals page", grepl('id="signals"', page, fixed = TRUE))
after <- sub('^.*id="signals"', "", page)
check_that("the Signals page names Niger, the state with a signal in 2026-W46", grepl("Niger", after, fixed = TRUE))
check_that("the By state page is still there (Borno, 276 cases)", grepl("276 cases", page, fixed = TRUE))
rep <- flat(here("docs", "reports.html"))
check_that("docs/reports.html links to 7 PDFs", lengths(regmatches(rep, gregexpr("sitrep_2026-W46_[A-Za-z]+[.]pdf", rep)))[1] >= 7)
check_that("the folder docs/ has a .nojekyll file", file.exists(here("docs", ".nojekyll")))
check_summary()
