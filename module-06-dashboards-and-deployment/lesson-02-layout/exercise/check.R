# check-exercise.R: renders site/exercise.qmd and checks what is in the web page it makes.
# Run it from your project folder:   Rscript scripts/check-exercise.R   (or Source it in RStudio)

library(here)
source(here("R", "course-check.R"))

qmd_file  <- here("site", "exercise.qmd")
html_file <- here("site", "exercise.html")
unlink(html_file)
res  <- suppressWarnings(system2("quarto", c("render", shQuote(qmd_file)), stdout = TRUE, stderr = TRUE))
page <- if (file.exists(html_file)) gsub("\\s+", " ", paste(readLines(html_file, warn = FALSE, encoding = "UTF-8"), collapse = " ")) else ""
src  <- paste(readLines(qmd_file, warn = FALSE, encoding = "UTF-8"), collapse = "\n")

# the text of a value box with a given title ("" if there is none)
box <- function(title) {
  m <- regmatches(page, regexec(paste0('value-box-title"> ', title, ' </p> <p class="value-box-value"> ([^<]*?) </p>'), page))[[1]]
  if (length(m) == 2) m[2] else ""
}
check_that("the page renders without an error", file.exists(html_file) && is.null(attr(res, "status")))
check_that("the page has a tab called 'By state'", grepl('nav-link[^>]*> ?By state', page) || grepl('>By state<', page))
check_that("the page has a tab called 'By sex'", grepl('>By sex<', page))
check_that("the 'By sex' tab shows both sexes", grepl("Female", page, fixed = TRUE) && grepl("Male", page, fixed = TRUE))
check_that("the epi curve is still there", grepl("Cases per week", page, fixed = TRUE))
check_summary()
