# check-project.R: checks your Module 7 project.
# Run it from your project folder:   Rscript scripts/check-project.R   (about 2 minutes: it runs the build)
# It reads and checks the workflow file, and runs the same commands as the workflow on your computer.
# It does NOT run anything on GitHub.

library(here)
library(yaml)
source(here("R", "course-check.R"))
source(here("R", "workflow_helpers.R"))

path <- here(".github", "workflows", "build-site.yml")
wf   <- tryCatch(read_yaml(path), error = function(e) list())
trig <- wf[["on"]]; if (is.null(trig)) trig <- wf[["TRUE"]]
all_steps <- unlist(lapply(wf$jobs, function(j) j$steps), recursive = FALSE)
issue_step <- Filter(function(s) !is.null(s$run) && grepl("gh issue create", s$run, fixed = TRUE), all_steps)
text <- paste(readLines(path, warn = FALSE, encoding = "UTF-8"), collapse = "\n")

cat("\nThe workflow file\n")
check_that("the checker finds no problems (check_workflow() is empty)", nrow(check_workflow(path)) == 0)
check_that("it still runs every Monday (a cron line ending in '* * 1')", any(grepl("\\* \\* 1$", vapply(trig$schedule, function(x) x$cron, ""))))
check_that("permissions include issues: write", identical(wf$permissions$issues, "write"))

cat("\nThe failure notice\n")
check_that("a step runs 'gh issue create'", length(issue_step) == 1)
check_that("that step runs only when the build failed (if: failure())", length(issue_step) == 1 && identical(issue_step[[1]]$`if`, "failure()"))
check_that("the step gets the token from the workflow (env: GH_TOKEN: ${{ github.token }})", length(issue_step) == 1 && grepl("github.token", issue_step[[1]]$env$GH_TOKEN, fixed = TRUE))
check_that("no secret is typed in the file (no 'ghp_' or 'github_pat_')", !grepl("ghp_|github_pat_", text))

cat("\nThe run on your computer\n")
out <- suppressWarnings(system2("Rscript", c(shQuote(here("scripts", "07-preflight.R")), "2026-W44"), stdout = TRUE, stderr = TRUE))
check_that("scripts/07-preflight.R runs with exit status 0", is.null(attr(out, "status")))
check_that("it ends with 'All good: you can push'", any(grepl("All good: you can push", out, fixed = TRUE)))
check_summary()
