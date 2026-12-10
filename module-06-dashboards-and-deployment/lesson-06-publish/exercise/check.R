# check-exercise.R: runs scripts/exercise.R and checks the function publish_ready().
# Run it from your project folder:   Rscript scripts/check-exercise.R   (or Source it in RStudio)

library(here)
source(here("R", "course-check.R"))
source(here("scripts", "exercise.R"))

make_site <- function(index = '<a href="about.html">About</a>', nojekyll = TRUE, about = TRUE) {
  d <- tempfile("site"); dir.create(d)
  writeLines(index, file.path(d, "index.html"))
  if (about)    writeLines("<p>About</p>", file.path(d, "about.html"))
  if (nojekyll) file.create(file.path(d, ".nojekyll"))
  d
}
ready <- function(d) if (is.function(publish_ready)) isTRUE(tryCatch(publish_ready(d), error = function(e) NA)) else FALSE
not_ready <- function(d) if (is.function(publish_ready)) identical(tryCatch(publish_ready(d), error = function(e) NA), FALSE) else FALSE

check_that("a good folder is ready", ready(make_site()))
check_that("a folder with no .nojekyll is NOT ready", not_ready(make_site(nojekyll = FALSE)))
check_that("a folder with a broken link is NOT ready", not_ready(make_site(about = FALSE)))
check_that("a folder with a link to a file on your computer is NOT ready", not_ready(make_site('<a href="file:///C:/Users/me/x.html">x</a>')))
d <- make_site(); file.remove(file.path(d, "index.html"))
check_that("a folder with no index.html is NOT ready", not_ready(d))
check_summary()
