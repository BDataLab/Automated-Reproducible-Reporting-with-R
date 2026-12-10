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
check_that("the name is Hello", identical(wf$name, "Hello"))
check_that("it runs by hand (workflow_dispatch)", "workflow_dispatch" %in% names(trig))
check_that("the job hello runs on ubuntu-latest", identical(jobs$hello[["runs-on"]], "ubuntu-latest"))
check_that("the first step gets the files with actions/checkout", length(uses("hello")) >= 1 && grepl("^actions/checkout@", uses("hello")[1]))
check_that("a step prints 'Hello from my first workflow'", any(grepl("echo", runs("hello"), fixed = TRUE) & grepl("Hello from my first workflow", runs("hello"), fixed = TRUE)))
check_summary()
