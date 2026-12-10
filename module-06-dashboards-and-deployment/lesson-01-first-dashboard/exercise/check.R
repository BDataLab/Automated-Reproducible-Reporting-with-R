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
ll <- read.csv(here("data", "clean", "linelist_clean.csv"))
check_that("there are three value boxes", length(gregexpr("bslib-value-box", page, fixed = TRUE)[[1]]) >= 3 && lengths(regmatches(page, gregexpr('class="value-box-title"', page)))[1] == 3)
check_that("the Cases box shows 847", box("Cases") == "847")
check_that("the States box shows the number of states (6)", box("States") == as.character(length(unique(ll$state))))
check_that("the Median age box shows the median age", box("Median age") == as.character(median(ll$age, na.rm = TRUE)))
check_summary()
