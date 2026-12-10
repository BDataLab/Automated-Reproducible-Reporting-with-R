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
p <- wf$permissions
check_that("permissions: pages: write", identical(p$pages, "write"))
check_that("permissions: id-token: write and contents: read", identical(p[["id-token"]], "write") && identical(p$contents, "read"))
check_that("there is a job called deploy that needs build", !is.null(jobs$deploy) && identical(unlist(jobs$deploy$needs), "build"))
check_that("the deploy job uses the environment github-pages", identical(jobs$deploy$environment$name, "github-pages") || identical(jobs$deploy$environment, "github-pages"))
check_that("the deploy job uses actions/deploy-pages", any(grepl("^actions/deploy-pages@", uses("deploy"))))
check_that("the deploy job has a time limit", !is.null(jobs$deploy[["timeout-minutes"]]))
check_summary()
