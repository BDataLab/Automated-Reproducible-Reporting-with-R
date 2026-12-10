# check-exercise.R: renders reports/exercise.qmd and checks what is in it.
# Run it from your project folder:   Rscript scripts/check-exercise.R   (or Source it in RStudio)

library(here)
source(here("R", "course-check.R"))

qmd_file <- here("reports", "exercise.qmd")
res      <- suppressWarnings(system2("quarto", c("render", shQuote(qmd_file), "-M", "keep-typ:true"), stdout = TRUE, stderr = TRUE))
typ_file <- here("reports", "exercise.typ")
typ      <- if (file.exists(typ_file)) paste(readLines(typ_file, warn = FALSE, encoding = "UTF-8"), collapse = "\n") else ""
qmd      <- paste(readLines(qmd_file, warn = FALSE, encoding = "UTF-8"), collapse = "\n")
has      <- function(x) grepl(x, typ, fixed = TRUE)

check_that("the report renders to a PDF without errors", is.null(attr(res, "status")) && file.exists(here("reports", "exercise.pdf")))
check_that("the table has the label tbl-status", has("<tbl-status>"))
check_that("the caption is 'Cases by status.'", has("Cases by status."))
check_that("the table shows Confirmed 305 and Suspected 542", has("Confirmed") && has("305") && has("Suspected") && has("542"))
check_that("the column names are Status, Cases and % of all cases", has("Status") && has("% of all cases"))
check_that("the text refers to the table with @tbl-status", has("@tbl-status"))
check_summary()
