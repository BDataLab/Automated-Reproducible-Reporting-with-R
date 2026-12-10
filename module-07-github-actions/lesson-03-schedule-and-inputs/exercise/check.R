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
check_that("it runs on a schedule", !is.null(trig$schedule))
check_that("the cron line is '30 7 * * 3' (Wednesday, 07:30 UTC)", identical(trig$schedule[[1]]$cron, "30 7 * * 3"))
check_that("the button is still there, with an input called week", "workflow_dispatch" %in% names(trig) && !is.null(trig$workflow_dispatch$inputs$week))
b <- steps("build")
build <- Filter(function(s) !is.null(s$run) && grepl("06-build-site.R", s$run, fixed = TRUE), b)
check_that("the build step passes the week with env: WEEK", length(build) == 1 && grepl("inputs.week", build[[1]]$env$WEEK, fixed = TRUE))
check_that("the run line uses $WEEK and no ${{ }} (so an input cannot inject commands)", length(build) == 1 && grepl("$WEEK", build[[1]]$run, fixed = TRUE) && !grepl("${{", build[[1]]$run, fixed = TRUE))
check_summary()
