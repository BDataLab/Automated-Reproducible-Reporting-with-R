# test-module-07.R
# Tests Module 7. It CANNOT run anything on GitHub. What it does check:
#   - every workflow file in every code snapshot is valid YAML with the right shape (triggers, jobs, steps, order);
#   - the workflow checker (check_workflow) is quiet on the finished workflow and finds the planted problems;
#   - the shell commands of the build job (the `run:` lines) really work when run in order on this computer,
#     with WEEK and GITHUB_STEP_SUMMARY set as GitHub would set them;
#   - the summary script, the pre-push script, every exercise solution (and starter fails), and the module project.
# Needs Quarto and the R packages "quarto" and "yaml". Takes about 10 minutes.
# Run from the "course" folder:   Rscript tools/test-module-07.R
# Set KEEP_LOG=<path> to save the output of every run.

Sys.setenv(RENV_CONFIG_AUTOLOADER_ENABLED = "FALSE")
suppressMessages(library(yaml))
module   <- "module-07-github-actions"
template <- normalizePath("project-template")
m3_funcs <- normalizePath("module-03-epi-analysis/lesson-07-key-messages-and-report-tables/code/end/R/epi_functions.R")
logo     <- normalizePath("module-04-quarto-reports-and-typst/assets/logo.png")
m5_end   <- normalizePath("module-05-parameterized-reporting/lesson-07-one-command/code/end")
m6_end   <- normalizePath("module-06-dashboards-and-deployment/lesson-07-keep-it-up-to-date/code/end")
work     <- file.path(tempdir(), "module07-test")
log_path <- Sys.getenv("KEEP_LOG", "")
failures <- 0L
if (nzchar(log_path)) unlink(log_path)

copy_into <- function(from_dir, to_dir) {
  if (!dir.exists(from_dir)) return(invisible())
  dir.create(to_dir, recursive = TRUE, showWarnings = FALSE)
  file.copy(list.files(from_dir, full.names = TRUE, all.files = TRUE, no.. = TRUE), to_dir, recursive = TRUE, overwrite = TRUE)
}
fresh_project <- function() {
  unlink(work, recursive = TRUE, force = TRUE)
  suppressWarnings(dir.create(work))
  copy_into(template, work)
  file.copy(m3_funcs, file.path(work, "R"), overwrite = TRUE)
  copy_into(m5_end, work)
  copy_into(m6_end, work)
  file.copy(logo, file.path(work, "reports", "logo.png"), overwrite = TRUE)
}
run_cmd <- function(cmd, args, label, env = character()) {
  old <- setwd(work); on.exit(setwd(old), add = TRUE)
  if (length(env)) {                                   # set the variables for this command only
    kv <- strsplit(env, "=", fixed = TRUE); nm <- vapply(kv, `[`, "", 1); val <- vapply(kv, function(x) paste(x[-1], collapse = "="), "")
    saved <- Sys.getenv(nm, unset = NA); do.call(Sys.setenv, as.list(setNames(val, nm)))
    on.exit(for (i in seq_along(nm)) if (is.na(saved[i])) Sys.unsetenv(nm[i]) else do.call(Sys.setenv, as.list(setNames(saved[i], nm[i]))), add = TRUE)
  }
  out <- suppressWarnings(system2(cmd, args, stdout = TRUE, stderr = TRUE))
  status <- attr(out, "status"); if (is.null(status)) status <- 0L
  if (nzchar(log_path)) cat("\n===== ", label, " =====\n", paste(out, collapse = "\n"), "\n", file = log_path, append = TRUE, sep = "")
  list(ok = status == 0L, status = status, out = out)
}
report <- function(label, ok, out) {
  cat(if (ok) "  PASS " else "  FAIL ", label, "\n", sep = "")
  if (!ok) { failures <<- failures + 1L; cat(paste("      ", tail(out, 8)), sep = "\n") }
}
read_txt <- function(...) { f <- file.path(work, ...); if (file.exists(f)) paste(readLines(f, warn = FALSE, encoding = "UTF-8"), collapse = "\n") else "" }
has_file <- function(...) file.exists(file.path(work, ...))

wf_read <- function(path = file.path(work, ".github", "workflows", "build-site.yml")) {
  wf <- tryCatch(read_yaml(path), error = function(e) NULL)
  if (is.null(wf)) return(NULL)
  trig <- wf[["on"]]; if (is.null(trig)) trig <- wf[["TRUE"]]
  list(wf = wf, trig = trig,
       uses = function(job) vapply(wf$jobs[[job]]$steps, function(s) if (is.null(s$uses)) "" else s$uses, ""),
       runs = function(job) vapply(wf$jobs[[job]]$steps, function(s) if (is.null(s$run)) "" else s$run, ""))
}

# a bash that has R on its PATH (Git Bash on Windows; plain bash elsewhere)
bash_exe <- local({ g <- "C:/Program Files/Git/bin/bash.exe"; if (file.exists(g)) g else "bash" })
with_r_path <- function(env) c(env, paste0("PATH=", R.home("bin"), .Platform$path.sep, Sys.getenv("PATH")))

# run the `run:` lines of the build job, in order, like the runner would (the `uses:` steps cannot be run here)
simulate_runner <- function(label, week = "2026-W44") {
  w <- wf_read(); summ <- file.path(work, "step-summary.md"); unlink(summ)
  out_all <- character(); ok <- TRUE
  for (s in w$wf$jobs$build$steps) {
    if (is.null(s$run)) next
    if (!is.null(s$`if`) && identical(s$`if`, "failure()")) next
    env <- with_r_path(c(paste0("WEEK=", week), paste0("GITHUB_STEP_SUMMARY=", gsub("\\\\", "/", summ))))
    res <- run_cmd(bash_exe, c("-c", shQuote(s$run)), paste(label, s$name), env = env)
    out_all <- c(out_all, res$out)
    if (!res$ok) { ok <- FALSE; break }
  }
  list(ok = ok, out = out_all, summary = if (file.exists(summ)) paste(readLines(summ, warn = FALSE), collapse = "\n") else "")
}

# ---- 1. every code snapshot ----
cat("Workflow files\n")
for (lesson in list.dirs(module, recursive = FALSE)) {
  code <- file.path(lesson, "code")
  if (!dir.exists(code)) next
  L <- basename(lesson)
  for (snap in list.dirs(code, recursive = FALSE)) {
    S <- basename(snap); key <- paste0(L, "/", S)
    fresh_project(); copy_into(snap, work)
    if (!has_file(".github", "workflows", "build-site.yml")) next
    w <- wf_read()
    ok <- !is.null(w) && !is.null(w$trig) && length(w$wf$jobs) > 0 &&
      all(vapply(w$wf$jobs, function(j) !is.null(j[["runs-on"]]) && length(j$steps) > 0, TRUE)) &&
      all(vapply(unlist(lapply(w$wf$jobs, function(j) j$steps), recursive = FALSE), function(s) !is.null(s$uses) || !is.null(s$run), TRUE))
    if (ok && S == "end") ok <- switch(L,
      "lesson-01-first-workflow" = "workflow_dispatch" %in% names(w$trig) && "push" %in% names(w$trig) && grepl("^actions/checkout@", w$uses("build")[1]),
      "lesson-02-r-and-quarto" = {
        u <- w$uses("build"); r <- w$runs("build")
        i <- c(grep("^actions/checkout@", u)[1], grep("setup-r@", u)[1], grep("quarto-actions/setup@", u)[1], grep("setup-r-dependencies@", u)[1], grep("06-build-site.R", r)[1])
        !anyNA(i) && !is.unsorted(i, strictly = TRUE) },
      "lesson-03-schedule-and-inputs" = identical(w$trig$schedule[[1]]$cron, "0 6 * * 1") && !is.null(w$trig$workflow_dispatch$inputs$week) &&
        !any(grepl("${{", w$runs("build"), fixed = TRUE)) && "data/raw/**" %in% unlist(w$trig$push$paths),
      "lesson-04-failures-and-summary" = isTRUE(w$wf$jobs$build[["timeout-minutes"]] == 30) && any(grepl("GITHUB_STEP_SUMMARY", w$runs("build"), fixed = TRUE)) && any(grepl("^actions/upload-artifact@", w$uses("build"))),
      "lesson-05-publish-pages" = identical(w$wf$permissions$pages, "write") && identical(unlist(w$wf$jobs$deploy$needs), "build") && any(grepl("^actions/deploy-pages@", w$uses("deploy"))) && any(grepl("^actions/upload-pages-artifact@", w$uses("build"))),
      "lesson-06-safe-and-tidy" = !is.null(w$wf$concurrency$group),
      TRUE)
    report(paste(key, "(workflow file)"), ok, character())
  }
}

# ---- 2. the checker ----
cat("The workflow checker\n")
l6 <- file.path(module, "lesson-06-safe-and-tidy", "code", "end")
if (dir.exists(l6)) {
  fresh_project(); copy_into(l6, work)
  res <- run_cmd("Rscript", shQuote(file.path("scripts", "07-check-workflow.R")), "lint good")
  report("lesson 7.6: the finished workflow has no problems (exit 0)", res$ok && any(grepl("no problems found", res$out)), res$out)
  p <- file.path(work, ".github", "workflows", "build-site.yml")
  t <- readLines(p, warn = FALSE)
  t <- sub("actions/checkout@v7", "actions/checkout@main", t, fixed = TRUE)
  t <- sub("run: Rscript scripts/06-build-site.R $WEEK", "run: Rscript scripts/06-build-site.R ${{ inputs.week }}", t, fixed = TRUE)
  t <- t[!grepl("timeout-minutes: 10", t, fixed = TRUE)]
  writeLines(t, p)
  res <- run_cmd("Rscript", shQuote(file.path("scripts", "07-check-workflow.R")), "lint bad")
  report("lesson 7.6: a pinned-to-main action, an input inside run: and a missing timeout are all found (exit 1)",
         !res$ok && any(grepl("3 problem", res$out)) && any(grepl("pinned", res$out)) && any(grepl("injection", res$out)) && any(grepl("timeout", res$out)), res$out)
  writeLines("name: x\njobs: {}\n", p)
  res <- run_cmd("Rscript", shQuote(file.path("scripts", "07-check-workflow.R")), "lint no trigger")
  report("lesson 7.6: a file with no trigger is reported", !res$ok && any(grepl("trigger", res$out)), res$out)
}

# ---- 3. the commands of the build job, run in order ----
cat("The build job's shell commands\n")
for (spec in list(c("lesson-02-r-and-quarto", "step-04-build"), c("lesson-03-schedule-and-inputs", "end"), c("lesson-04-failures-and-summary", "end"), c("lesson-06-safe-and-tidy", "end"))) {
  snap <- file.path(module, spec[1], "code", spec[2])
  if (!dir.exists(snap)) next
  fresh_project(); copy_into(snap, work)
  wk <- if (spec[1] == "lesson-02-r-and-quarto") "2026-W46" else "2026-W44"   # lesson 7.2 has no week input yet: the build uses the latest week
  r <- simulate_runner(paste(spec, collapse = "/"), week = wk)
  ok <- r$ok && has_file("docs", "index.html") && has_file("docs", "reports", paste0("sitrep_", wk, "_Borno.pdf")) && any(grepl("7 reports, 0 broken links", r$out))
  if (spec[1] %in% c("lesson-04-failures-and-summary", "lesson-06-safe-and-tidy"))
    ok <- ok && grepl("## Weekly site build", r$summary, fixed = TRUE) && grepl("**7 reports** for 2026-W44: 7 ok, 0 failed.", r$summary, fixed = TRUE) && grepl("| Borno | ok |", r$summary, fixed = TRUE)
  report(paste(paste(spec, collapse = "/"), "(run: lines work in order)"), ok, r$out)
}
# an empty WEEK (a scheduled run) must work too: the unquoted $WEEK disappears
fresh_project(); copy_into(file.path(module, "lesson-03-schedule-and-inputs", "code", "end"), work)
res <- run_cmd(bash_exe, c("-c", shQuote("Rscript scripts/06-build-site.R $WEEK")), "empty WEEK", env = with_r_path("WEEK="))
report("lesson 7.3: with an empty week (a scheduled run) the build uses the latest week (2026-W46)", res$ok && any(grepl("Site for 2026-W46 built", res$out)), res$out)

# ---- 4. the summary script and the pre-push script ----
cat("Summary and pre-push scripts\n")
fresh_project(); copy_into(file.path(module, "lesson-04-failures-and-summary", "code", "step-02-step-summary"), work)
dir.create(file.path(work, "output", "reports"), recursive = TRUE, showWarnings = FALSE)
write.csv(data.frame(state = c("All", "Borno"), week_to = "2026-W46", file = c("a.pdf", NA), status = c("ok", "FAILED"), seconds = c(6.1, 5.2), error = c(NA, "boom")), file.path(work, "output", "reports", "manifest.csv"), row.names = FALSE)
res <- run_cmd("Rscript", shQuote(file.path("scripts", "07-step-summary.R")), "summary fake")
report("lesson 7.4: the summary says '2 reports for 2026-W46: 1 ok, 1 failed' and lists both", res$ok && any(grepl("**2 reports** for 2026-W46: 1 ok, 1 failed.", res$out, fixed = TRUE)) && any(grepl("| Borno | FAILED | 5.2 |", res$out, fixed = TRUE)), res$out)
unlink(file.path(work, "output", "reports", "manifest.csv"))
res <- run_cmd("Rscript", shQuote(file.path("scripts", "07-step-summary.R")), "summary none")
report("lesson 7.4: with no manifest the summary says so (and does not fail)", res$ok && any(grepl("No manifest found", res$out)), res$out)

l7 <- file.path(module, "lesson-07-before-you-push", "code", "end")
if (dir.exists(l7)) {
  fresh_project(); copy_into(l7, work)
  res <- run_cmd("Rscript", c(shQuote(file.path("scripts", "07-preflight.R")), "2026-W44"), "preflight good")
  report("lesson 7.7: the pre-push script runs the 3 steps and ends with 'All good: you can push'", res$ok && any(grepl("All good: you can push", res$out, fixed = TRUE)) && any(grepl("7 ok, 0 failed", res$out, fixed = TRUE)), res$out)
  fresh_project(); copy_into(l7, work)
  p <- file.path(work, ".github", "workflows", "build-site.yml")
  writeLines(sub("actions/checkout@v7", "actions/checkout@main", readLines(p, warn = FALSE), fixed = TRUE), p)
  res <- run_cmd("Rscript", c(shQuote(file.path("scripts", "07-preflight.R")), "2026-W44"), "preflight bad workflow")
  report("lesson 7.7: the pre-push script stops at the first step when the workflow has a problem", !res$ok && any(grepl("fix the workflow file first", res$out)) && !any(grepl("2/3", res$out)), res$out)
}

# ---- 5. exercises ----
cat("Exercises\n")
for (lesson in list.dirs(module, recursive = FALSE)) {
  ex <- file.path(lesson, "exercise")
  if (!file.exists(file.path(ex, "check.R"))) next
  for (kind in c("solution", "starter")) {
    fresh_project()
    copy_into(file.path(lesson, "code", "end"), work)
    dir.create(file.path(work, "scripts"), showWarnings = FALSE)
    dir.create(file.path(work, ".github", "workflows"), recursive = TRUE, showWarnings = FALSE)
    src <- list.files(ex, pattern = paste0("^", kind, "[.]"), full.names = TRUE)
    if (grepl("[.]yml$", src)) file.copy(src, file.path(work, ".github", "workflows", "exercise.yml"), overwrite = TRUE)
    else                       file.copy(src, file.path(work, "scripts", "exercise.R"), overwrite = TRUE)
    file.copy(file.path(ex, "check.R"), file.path(work, "scripts", "check-exercise.R"), overwrite = TRUE)
    res <- run_cmd("Rscript", shQuote(file.path("scripts", "check-exercise.R")), paste(basename(lesson), kind))
    if (kind == "solution") {
      report(paste(basename(lesson), "exercise solution"), res$ok && any(grepl("checks passed", res$out)) && !any(grepl("not yet", res$out)), res$out)
    } else {
      report(paste(basename(lesson), "starter fails its checks until you fill it in"), any(grepl("not yet", res$out)) || !res$ok, res$out)
    }
  }
}

# ---- 6. module project ----
proj <- file.path(module, "lesson-08-module-project", "project")
if (dir.exists(file.path(proj, "solution"))) {
  cat("Module project\n")
  fresh_project()
  copy_into(file.path(proj, "solution"), work)
  dir.create(file.path(work, "scripts"), showWarnings = FALSE)
  file.copy(file.path(proj, "check-project.R"), file.path(work, "scripts", "check-project.R"), overwrite = TRUE)
  res <- run_cmd("Rscript", shQuote(file.path("scripts", "check-project.R")), "project check")
  report("project solution passes the project check", res$ok && any(grepl("checks passed", res$out)) && !any(grepl("not yet", res$out)), res$out)
  fresh_project()
  copy_into(file.path(module, "lesson-07-before-you-push", "code", "end"), work)
  dir.create(file.path(work, "scripts"), showWarnings = FALSE)
  file.copy(file.path(proj, "check-project.R"), file.path(work, "scripts", "check-project.R"), overwrite = TRUE)
  res2 <- run_cmd("Rscript", shQuote(file.path("scripts", "check-project.R")), "project check, nothing added")
  report("project check fails before the project work is done", any(grepl("not yet", res2$out)) || !res2$ok, res2$out)
}

cat("\n", if (failures == 0L) "ALL TESTS PASSED" else paste(failures, "FAILURE(S)"), "\n", sep = "")
if (failures > 0L) quit(status = 1)
