# check-project.R: checks your Module 4 project.
# Run it from your project folder:   Rscript scripts/check-project.R   (or Source it in RStudio)

library(here)
source(here("R", "course-check.R"))

qmd_file <- here("reports", "sitrep.qmd")
res      <- suppressWarnings(system2("quarto", c("render", shQuote(qmd_file), "-M", "keep-typ:true"), stdout = TRUE, stderr = TRUE))
typ_file <- here("reports", "sitrep.typ")
typ      <- if (file.exists(typ_file)) paste(readLines(typ_file, warn = FALSE, encoding = "UTF-8"), collapse = "\n") else ""
qmd      <- paste(readLines(qmd_file, warn = FALSE, encoding = "UTF-8"), collapse = "\n")
has      <- function(x) grepl(x, typ, fixed = TRUE)
n_kpi    <- lengths(regmatches(typ, gregexpr('kpi("', typ, fixed = TRUE)))

cat("\nThe report\n")
check_that("the report renders to a PDF without errors", is.null(attr(res, "status")) && file.exists(here("reports", "sitrep.pdf")))
check_that("the report still has the lesson numbers (847 cases, KPI boxes, key messages)", has("847 cases") && n_kpi >= 4 && has("Key messages"))

cat("\nYour changes\n")
check_that("the organisation is your own (not 'Business Data Laboratory')",
           grepl("org:", qmd, fixed = TRUE) && !grepl('org: "Business Data Laboratory"', qmd, fixed = TRUE))
check_that("there is a table with the label tbl-lga", has("<tbl-lga>"))
check_that("the table shows Maiduguri with 117 cases", has("Maiduguri") && has("117"))
check_that("the text refers to the table with @tbl-lga", grepl("@tbl-lga", qmd, fixed = TRUE))
check_that("there are now 5 KPI boxes (one new box about LGAs)", n_kpi >= 5)
check_that("the numbers come from code: '117' is not typed in the .qmd file", !grepl("117", qmd, fixed = TRUE))

cat("\nWhat must not be lost\n")
check_that("the 'Simulated data' notice is still in the report", has("Simulated data"))
check_that("the report keeps its page breaks (at least 3)", lengths(regmatches(typ, gregexpr("#pagebreak()", typ, fixed = TRUE))) >= 3)
check_summary()
