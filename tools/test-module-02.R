# test-module-02.R
# Tests Module 2: every step folder runs, every exercise solution passes its own self-check,
# every starter is incomplete, and the module project solution passes the project check.
# Run from the "course" folder:   Rscript tools/test-module-02.R
# Set KEEP_LOG=<path> to save the output of every run.

Sys.setenv(RENV_CONFIG_AUTOLOADER_ENABLED = "FALSE")
module   <- "module-02-cleaning-pipelines"
template <- normalizePath("project-template")
w47      <- normalizePath(file.path(module, "lesson-07-when-the-data-surprises-you", "data", "linelist_2026-W47.csv"))
work     <- file.path(tempdir(), "module02-test")
log_path <- Sys.getenv("KEEP_LOG", "")
failures <- 0L
if (nzchar(log_path)) unlink(log_path)

copy_into <- function(from_dir, to_dir) {            # copy the CONTENTS of from_dir into to_dir
  if (!dir.exists(from_dir)) return(invisible())
  file.copy(list.files(from_dir, full.names = TRUE, all.files = TRUE, no.. = TRUE), to_dir, recursive = TRUE, overwrite = TRUE)
}
fresh_project <- function(add_w47 = FALSE) {
  unlink(work, recursive = TRUE, force = TRUE)
  suppressWarnings(dir.create(work))
  copy_into(template, work)
  if (add_w47) file.copy(w47, file.path(work, "data", "raw"))
}
run_r <- function(script, label) {                   # run a script (path relative to the work folder)
  old <- setwd(work); on.exit(setwd(old), add = TRUE)
  out <- suppressWarnings(system2("Rscript", shQuote(script), stdout = TRUE, stderr = TRUE))
  setwd(old)
  status <- attr(out, "status"); if (is.null(status)) status <- 0L
  if (nzchar(log_path)) cat("\n===== ", label, " =====\n", paste(out, collapse = "\n"), "\n", file = log_path, append = TRUE, sep = "")
  list(ok = status == 0L, out = out)
}
report <- function(label, ok, out) {
  cat(if (ok) "  PASS " else "  FAIL ", label, "\n", sep = "")
  if (!ok) { failures <<- failures + 1L; cat(paste("      ", tail(out, 8)), sep = "\n") }
}

# ---- 1. every code snapshot of every lesson ------------------------------------------
# Lesson 2.7 adds week 47. Two of its snapshots are EXPECTED to stop, with these messages:
expect_stop <- c("lesson-07-when-the-data-surprises-you/start"                       = "unknown state: Niger-",
                 "lesson-07-when-the-data-surprises-you/step-01-fix-state-spelling" = "onset date is after the report date in 2 row")
cat("Code snapshots\n")
for (lesson in list.dirs(module, recursive = FALSE)) {
  code <- file.path(lesson, "code")
  if (!dir.exists(code)) next
  for (snap in list.dirs(code, recursive = FALSE)) {
    key <- paste0(basename(lesson), "/", basename(snap))
    fresh_project(add_w47 = grepl("lesson-07", lesson))
    copy_into(snap, work)
    has_pipeline <- file.exists(file.path(work, "scripts", "02-pipeline.R"))
    script <- if (has_pipeline) file.path("scripts", "02-pipeline.R") else file.path("R", "clean_linelist.R")
    if (!file.exists(file.path(work, script))) next          # empty "start" of lesson 2.1
    res <- run_r(script, key)
    if (key %in% names(expect_stop)) {
      want <- expect_stop[[key]]
      report(paste(key, "(stops, as it should)"), !res$ok && any(grepl(want, res$out, fixed = TRUE)), res$out)
    } else {
      report(key, res$ok && !any(grepl("not yet", res$out)), res$out)
    }
  }
}

# ---- 2. exercises: solution passes, starter is incomplete -----------------------------
cat("Exercises\n")
for (lesson in list.dirs(module, recursive = FALSE)) {
  ex <- file.path(lesson, "exercise")
  if (!file.exists(file.path(ex, "solution.R"))) next
  prev_end <- file.path(lesson, "code", "end")             # the finished project files for this lesson
  for (kind in c("solution", "starter")) {
    fresh_project(add_w47 = grepl("lesson-07", lesson))
    copy_into(prev_end, work)
    dir.create(file.path(work, "scripts"), showWarnings = FALSE)
    file.copy(file.path(ex, paste0(kind, ".R")), file.path(work, "scripts", "exercise.R"), overwrite = TRUE)
    extra <- file.path(ex, "files"); copy_into(extra, work)  # optional extra files for the exercise
    res <- run_r(file.path("scripts", "exercise.R"), paste(basename(lesson), kind))
    if (kind == "solution") {
      report(paste(basename(lesson), "exercise solution"), res$ok && !any(grepl("not yet", res$out)) && any(grepl("checks passed", res$out)), res$out)
    } else {
      report(paste(basename(lesson), "starter fails its checks until you fill it in"), any(grepl("not yet", res$out)) || !res$ok, res$out)
    }
  }
}

# ---- 3. module project ----------------------------------------------------------------
proj <- file.path(module, "lesson-08-module-project", "project")
if (dir.exists(proj)) {
  cat("Module project\n")
  fresh_project(add_w47 = TRUE)
  copy_into(file.path(proj, "solution"), work)
  res1 <- run_r(file.path("scripts", "02-pipeline.R"), "project solution")
  report("project solution runs", res1$ok, res1$out)
  file.copy(file.path(proj, "check-project.R"), file.path(work, "scripts", "check-project.R"), overwrite = TRUE)
  res2 <- run_r(file.path("scripts", "check-project.R"), "project check")
  report("project check passes", res2$ok && any(grepl("checks passed", res2$out)) && !any(grepl("not yet", res2$out)), res2$out)
  # the checker must FAIL on an empty output folder
  fresh_project(add_w47 = TRUE)
  file.copy(file.path(proj, "check-project.R"), file.path(work, "scripts", "check-project.R"), overwrite = TRUE)
  res3 <- run_r(file.path("scripts", "check-project.R"), "project check, nothing run")
  report("project check fails when nothing has been run", any(grepl("not yet", res3$out)) || !res3$ok, res3$out)
}

cat("\n", if (failures == 0L) "ALL TESTS PASSED" else paste(failures, "FAILURE(S)"), "\n", sep = "")
quit(status = if (failures == 0L) 0L else 1L)
