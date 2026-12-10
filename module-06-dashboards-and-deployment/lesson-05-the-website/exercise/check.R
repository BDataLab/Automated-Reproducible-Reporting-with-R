# check-exercise.R: renders the small site in exercise-site/ and checks the pages.
# Run it from your project folder:   Rscript scripts/check-exercise.R   (or Source it in RStudio)

library(here)
source(here("R", "course-check.R"))

unlink(here("exercise-docs"), recursive = TRUE)
res <- suppressWarnings(system2("quarto", c("render", shQuote(here("exercise-site"))), stdout = TRUE, stderr = TRUE))
read <- function(f) if (file.exists(f)) gsub("\\s+", " ", paste(readLines(f, warn = FALSE, encoding = "UTF-8"), collapse = " ")) else ""
home  <- read(here("exercise-docs", "index.html"))
about <- read(here("exercise-docs", "about.html"))

check_that("the site renders without an error", is.null(attr(res, "status")))
check_that("the pages are saved in exercise-docs/ (index.html and about.html)", nzchar(home) && nzchar(about))
check_that("the pages have a navbar", grepl("navbar-nav", home, fixed = TRUE))
check_that("the navbar has a link 'Home'", grepl('nav-link-text"> ?Home', home) || grepl(">Home<", home))
check_that("the navbar has a link 'About'", grepl('nav-link-text"> ?About', home) || grepl(">About<", home))
check_that("the 'About' page has the same navbar", grepl("navbar-nav", about, fixed = TRUE))
check_summary()
