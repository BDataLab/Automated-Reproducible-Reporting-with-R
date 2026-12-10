# check-exercise.R: renders reports/exercise.qmd and checks what is in it.
# Run it from your project folder:   Rscript scripts/check-exercise.R   (or Source it in RStudio)

library(here)
source(here("R", "course-check.R"))

qmd_file <- here("reports", "exercise.qmd")
qmd      <- paste(readLines(qmd_file, warn = FALSE, encoding = "UTF-8"), collapse = "\n")

# render the report with some parameters, and return the Typst text it made (or "" if it failed)
render_typ <- function(...) {
  args <- c("render", shQuote(qmd_file), "-M", "keep-typ:true", ...)
  res  <- suppressWarnings(system2("quarto", args, stdout = TRUE, stderr = TRUE))
  f    <- here("reports", "exercise.typ")
  ok   <- is.null(attr(res, "status")) && file.exists(f)
  if (!ok) return("")
  paste(readLines(f, warn = FALSE, encoding = "UTF-8"), collapse = "\n")
}

kano <- render_typ("-P", "state:Kano")
all  <- render_typ("-P", "state:All")
check_that("the Kano report renders", nzchar(kano))
check_that("the Kano report says: Kano accounts for 13.7% of all 847 cases.", grepl("Kano accounts for 13.7% of all 847 cases.", kano, fixed = TRUE))
check_that("the report for All does not contain the sentence", nzchar(all) && !grepl("accounts for", all, fixed = TRUE))
check_that("the chunk uses results: asis and eval with is_all", grepl("results: asis", qmd, fixed = TRUE) && grepl("eval: !expr", qmd, fixed = TRUE) && grepl("is_all", qmd, fixed = TRUE))
check_summary()
