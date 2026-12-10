# check-exercise.R: reads .github/workflows/exercise.yml and checks what is in it.
# Run it from your project folder:   Rscript scripts/check-exercise.R   (or Source it in RStudio)

library(here)
library(yaml)
source(here("R", "course-check.R"))

wf    <- tryCatch(read_yaml(here(".github", "workflows", "exercise.yml")), error = function(e) NULL)
if (!is.list(wf)) wf <- list()
trig  <- wf[["on"]]; if (is.null(trig)) trig <- wf[["TRUE"]]      # YAML reads the key "on" as TRUE
jobs  <- wf$jobs
steps <- function(job) if (!is.null(jobs[[job]]$steps)) jobs[[job]]$steps else list()
uses  <- function(job) vapply(steps(job), function(s) if (is.null(s$uses)) "" else s$uses, "")
runs  <- function(job) vapply(steps(job), function(s) if (is.null(s$run)) "" else s$run, "")
check_that("the file is valid YAML with a name, a trigger and jobs", !is.null(wf$name) && !is.null(trig) && length(jobs) > 0)
u <- uses("build"); r <- runs("build")
pos <- function(pat) { i <- grep(pat, u); if (length(i)) i[1] else NA_integer_ }
check_that("the job sets up R", !is.na(pos("^r-lib/actions/setup-r@")))
check_that("the job sets up Quarto", !is.na(pos("^quarto-dev/quarto-actions/setup@")))
check_that("the job installs the packages, including here and readr", {
  s <- steps("build"); i <- grep("setup-r-dependencies@", u)
  length(i) == 1 && grepl("any::here", s[[i]]$with$packages, fixed = TRUE) && grepl("any::readr", s[[i]]$with$packages, fixed = TRUE) })
check_that("the build step runs scripts/06-build-site.R", any(grepl("Rscript scripts/06-build-site.R", r, fixed = TRUE)))
check_that("the order is right: checkout, R, Quarto, packages, build", {
  b <- grep("06-build-site.R", r)[1]
  !anyNA(c(pos("^actions/checkout@"), pos("^r-lib/actions/setup-r@"), pos("^quarto-dev"), pos("setup-r-dependencies"))) && !is.na(b) &&
    pos("^actions/checkout@") < pos("^r-lib/actions/setup-r@") && pos("^r-lib/actions/setup-r@") < pos("setup-r-dependencies") && pos("setup-r-dependencies") < b })
check_summary()
