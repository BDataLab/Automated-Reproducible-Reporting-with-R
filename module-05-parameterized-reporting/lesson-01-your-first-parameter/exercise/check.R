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
check_that("the report renders for state = Kano", nzchar(kano))
check_that("for Kano the sentence says: Cases in Kano: 116.", grepl("Cases in Kano: 116.", kano, fixed = TRUE))
check_that("for All it says: Cases in All: 847.", grepl("Cases in All: 847.", all, fixed = TRUE))
check_that("the number is not typed by hand", !grepl("116", qmd, fixed = TRUE) && !grepl("847", qmd, fixed = TRUE))
check_summary()
