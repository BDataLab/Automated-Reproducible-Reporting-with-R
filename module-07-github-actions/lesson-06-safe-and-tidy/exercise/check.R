# check-exercise.R: runs scripts/exercise.R and checks the function unnamed_steps().
# Run it from your project folder:   Rscript scripts/check-exercise.R   (or Source it in RStudio)

library(here)
source(here("R", "course-check.R"))
source(here("scripts", "exercise.R"))

good <- tempfile(fileext = ".yml")
writeLines(c("name: T", "on: push", "jobs:", "  a:", "    runs-on: ubuntu-latest", "    steps:",
             "      - name: One", "        run: echo 1", "      - name: Two", "        run: echo 2"), good)
bad <- tempfile(fileext = ".yml")
writeLines(c("name: T", "on: push", "jobs:", "  a:", "    runs-on: ubuntu-latest", "    steps:",
             "      - name: One", "        run: echo 1", "      - run: echo 2",
             "  b:", "    runs-on: ubuntu-latest", "    steps:", "      - run: echo 3", "      - name: Four", "        run: echo 4"), bad)
f <- function(p) if (is.function(unnamed_steps)) tryCatch(unnamed_steps(p), error = function(e) NULL) else NULL
r_good <- f(good); r_bad <- f(bad)

check_that("for a file where every step has a name, the table has no rows", is.data.frame(r_good) && nrow(r_good) == 0)
check_that("for the other file it finds the 2 steps without a name", is.data.frame(r_bad) && nrow(r_bad) == 2)
check_that("the table has the columns job and step", is.data.frame(r_bad) && all(c("job", "step") %in% names(r_bad)))
check_that("it says where: job a step 2, and job b step 1", is.data.frame(r_bad) && nrow(r_bad) == 2 && identical(paste(r_bad$job, r_bad$step), c("a 2", "b 1")))
check_summary()
