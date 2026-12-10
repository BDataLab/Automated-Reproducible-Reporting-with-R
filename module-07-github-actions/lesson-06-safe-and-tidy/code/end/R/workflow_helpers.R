# workflow_helpers.R
# Check a GitHub Actions workflow file BEFORE you push it. Used by scripts/07-check-workflow.R.
#
# SIMULATED DATA: state and LGA names are real places, but every case is invented.

library(here)
library(yaml)
library(tibble)

# one row per problem found (an empty table means the file looks fine)
check_workflow <- function(path = here(".github", "workflows", "build-site.yml")) {
  problems <- tibble(rule = character(), where = character(), message = character())
  add <- function(rule, where, message) problems <<- rbind(problems, tibble(rule = rule, where = where, message = message))

  if (!file.exists(path)) { add("file", path, "the workflow file does not exist"); return(problems) }
  wf <- tryCatch(read_yaml(path), error = function(e) NULL)
  if (is.null(wf)) { add("yaml", path, "the file is not valid YAML"); return(problems) }

  # YAML reads the key "on" as TRUE (a famous trap): accept both
  triggers <- wf[["on"]]; if (is.null(triggers)) triggers <- wf[["TRUE"]]
  if (is.null(triggers)) add("trigger", "on", "no trigger: the workflow would never run")
  if (is.null(wf$jobs) || length(wf$jobs) == 0) { add("jobs", "jobs", "no jobs"); return(problems) }

  for (job_name in names(wf$jobs)) {
    job <- wf$jobs[[job_name]]
    if (is.null(job[["runs-on"]])) add("runs-on", job_name, "the job has no runs-on")
    if (is.null(job[["timeout-minutes"]])) add("timeout", job_name, "no timeout-minutes: a stuck job runs for up to 6 hours")
    for (i in seq_along(job$steps)) {
      step  <- job$steps[[i]]
      label <- paste0(job_name, ", step ", i)
      if (!is.null(step$uses) && grepl("@(main|master)$", step$uses))
        add("pinned", label, paste0(step$uses, " follows a branch that can change: use a version like @v2"))
      if (!is.null(step$run) && grepl("\\$\\{\\{ *(github\\.event|inputs)\\.", step$run))
        add("injection", label, "an input is written inside run: pass it with env: and use $NAME instead")
    }
  }
  problems
}
