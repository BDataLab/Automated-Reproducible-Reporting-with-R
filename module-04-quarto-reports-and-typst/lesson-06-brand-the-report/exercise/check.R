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
check_that("there is a KPI box with 448 Female cases", has('kpi("448", "Female cases")'))
check_that("there is a KPI box with 399 Male cases", has('kpi("399", "Male cases")'))
check_that("there is a KPI box with 36% Confirmed", has('kpi("36%", "Confirmed")'))
check_that("the KPI boxes come from kpi_row() and the values are not typed by hand", grepl("kpi_row(", qmd, fixed = TRUE) && !grepl("448", qmd, fixed = TRUE))
check_summary()
