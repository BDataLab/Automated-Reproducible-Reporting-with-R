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
check_that("the report has a section called Sex and status", has("= Sex and status"))
check_that("the table is in the report (Female, 448 cases)", has("Female") && has("448"))
check_that("the code is hidden (echo: false)", !has("count_pct("))
check_that("you wrote a sentence of your own after the table", grepl("```\\s*\\n+\\s*[A-Za-z]", sub(".*Sex and status", "", qmd)))
check_summary()
