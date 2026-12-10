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
check_that("the report contains the sentence '31 deaths were reported among 847 cases (CFR 3.7%).'", has("31 deaths were reported among 847 cases (CFR 3.7%)."))
check_that("the numbers come from inline code (at least 3 uses of `r ...`)", length(gregexpr("`r [a-z_]+`", qmd)[[1]]) >= 3 && gregexpr("`r [a-z_]+`", qmd)[[1]][1] > 0)
check_that("the numbers are NOT typed by hand in the .qmd file", !grepl("31 deaths", qmd, fixed = TRUE) && !grepl("847 cases", qmd, fixed = TRUE))
check_summary()
