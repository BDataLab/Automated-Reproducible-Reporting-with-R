# check-project.R: checks your Module 5 project.
# Run it from your project folder:   Rscript scripts/check-project.R   (about 2 minutes: it makes the reports)

library(here)
source(here("R", "course-check.R"))

read <- function(f) if (file.exists(f)) paste(readLines(f, warn = FALSE, encoding = "UTF-8"), collapse = "\n") else ""
qmd_file <- here("reports", "sitrep.qmd")
qmd      <- read(qmd_file)
helpers  <- read(here("R", "render_helpers.R"))
script   <- read(here("scripts", "05-render-reports.R"))

# render the Borno report with some parameters and return the Typst text it made (or "" if it failed)
borno <- function(...) {
  res <- suppressWarnings(system2("quarto", c("render", shQuote(qmd_file), "-M", "keep-typ:true", "-P", "state:Borno", ...), stdout = TRUE, stderr = TRUE))
  f <- here("reports", "sitrep.typ")
  if (is.null(attr(res, "status")) && file.exists(f)) read(f) else ""
}

cat("\nThe parameter\n")
check_that("sitrep.qmd has a new parameter top_n with a default of 5", grepl("top_n: 5", qmd, fixed = TRUE))
check_that("the LGA table uses params$top_n (not a typed 5)", grepl("params$top_n", qmd, fixed = TRUE))
typ2 <- borno("-P", "top_n:2")
check_that("with top_n = 2 the Borno table shows Maiduguri and Konduga but not Jere",
           grepl("Maiduguri", typ2, fixed = TRUE) && grepl("Konduga", typ2, fixed = TRUE) && !grepl("Jere", typ2, fixed = TRUE))
typ5 <- borno()
check_that("with the default the Borno table shows all four Borno LGAs, Bama included", grepl("Bama", typ5, fixed = TRUE))

cat("\nThe script\n")
check_that("render_report() has a top_n argument and passes it on", grepl("top_n = 5", helpers, fixed = TRUE) && grepl("top_n = top_n", helpers, fixed = TRUE))
check_that("the script asks for top_n = 3", grepl("top_n = 3", script, fixed = TRUE))
out <- suppressWarnings(system2("Rscript", shQuote(here("scripts", "05-render-reports.R")), stdout = TRUE, stderr = TRUE))
check_that("the script runs with exit status 0", is.null(attr(out, "status")))

cat("\nThe reports\n")
files <- here("output", "reports", paste0("sitrep_2026-W46_", c("All", "Borno", "Enugu", "Kano", "Lagos", "Niger", "Rivers"), ".pdf"))
check_that("all 7 PDFs are in output/reports/", all(file.exists(files)))
m <- if (file.exists(here("output", "reports", "manifest.csv"))) read.csv(here("output", "reports", "manifest.csv")) else NULL
check_that("manifest.csv lists 7 reports, all ok", !is.null(m) && nrow(m) == 7 && all(m$status == "ok"))
check_summary()
