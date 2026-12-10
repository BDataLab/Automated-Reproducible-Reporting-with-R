# test-module-01.R
# Tests Module 1: every step file runs without error, every exercise solution passes its own
# self-check, and the module project solution passes the project check.
# Run from the "course" folder:   Rscript tools/test-module-01.R
# Set KEEP_LOG=<path> to save the output of every step (used when writing the scripts).

Sys.setenv(RENV_CONFIG_AUTOLOADER_ENABLED = "FALSE")   # use your normal R library, not a project renv
module   <- "module-01-from-messy-files-to-tidy-data"
template <- normalizePath("project-template")
work     <- file.path(tempdir(), "module01-test")
log_path <- Sys.getenv("KEEP_LOG", "")
failures <- 0L

fresh_project <- function() {
  unlink(work, recursive = TRUE, force = TRUE)
  suppressWarnings(dir.create(work))
  file.copy(list.files(template, full.names = TRUE, all.files = TRUE, no.. = TRUE), work, recursive = TRUE)
}
run_script <- function(path, as = "scripts/01-clean.R", label = path) {
  dir.create(file.path(work, dirname(as)), showWarnings = FALSE, recursive = TRUE)
  file.copy(path, file.path(work, as), overwrite = TRUE)
  old <- setwd(work); on.exit(setwd(old), add = TRUE)
  out <- suppressWarnings(system2("Rscript", c(shQuote(as)), stdout = TRUE, stderr = TRUE))
  setwd(old)
  status <- attr(out, "status"); if (is.null(status)) status <- 0L
  if (nzchar(log_path)) cat("\n===== ", label, " =====\n", paste(out, collapse = "\n"), "\n", file = log_path, append = TRUE, sep = "")
  list(ok = status == 0L, out = out)
}
report <- function(label, res) {
  cat(if (res$ok) "  PASS " else "  FAIL ", label, "\n", sep = "")
  if (!res$ok) { failures <<- failures + 1L; cat(paste("      ", tail(res$out, 6)), sep = "\n") }
}
if (nzchar(log_path)) unlink(log_path)

# 1. every step file of every coding lesson
fresh_project()
cat("Step files\n")
for (lesson in list.dirs(module, recursive = FALSE)) {
  code <- file.path(lesson, "code")
  if (!dir.exists(code)) next
  for (f in sort(list.files(code, pattern = "[.]R$", full.names = TRUE))) {
    if (basename(f) == "start.R" && !grepl("lesson-04", lesson)) {}      # start files must run too
    if (basename(f) == "start.R" && grepl("lesson-04", lesson)) next      # empty on purpose
    fresh_project()
    report(file.path(basename(lesson), basename(f)), run_script(f, label = paste(basename(lesson), basename(f))))
  }
}

# 2. exercises: solution + self-check
cat("Exercises\n")
for (lesson in list.dirs(module, recursive = FALSE)) {
  sol <- file.path(lesson, "exercise", "solution.R")
  if (!file.exists(sol)) next
  fresh_project()
  # many exercises build on the finished cleaning script, so provide it
  if (file.exists(file.path(module, "lesson-08-check-and-save", "code", "end.R")))
    file.copy(file.path(module, "lesson-08-check-and-save", "code", "end.R"), file.path(work, "scripts", "01-clean.R"), overwrite = TRUE)
  res <- run_script(sol, as = "scripts/exercise.R", label = paste(basename(lesson), "exercise solution"))
  passed <- res$ok && !any(grepl("not yet", res$out)) && any(grepl("checks passed", res$out))
  report(paste(basename(lesson), "exercise solution"), list(ok = passed, out = res$out))
}


# 2b. starters must be INCOMPLETE: running one unchanged must report "not yet" (never pre-solved)
cat("Starters are incomplete
")
for (lesson in list.dirs(module, recursive = FALSE)) {
  st <- file.path(lesson, "exercise", "starter.R")
  if (!file.exists(st)) next
  fresh_project()
  if (file.exists(file.path(module, "lesson-08-check-and-save", "code", "end.R")))
    file.copy(file.path(module, "lesson-08-check-and-save", "code", "end.R"), file.path(work, "scripts", "01-clean.R"), overwrite = TRUE)
  res <- run_script(st, as = "scripts/exercise.R", label = paste(basename(lesson), "starter"))
  report(paste(basename(lesson), "starter fails its checks until you fill it in"), list(ok = any(grepl("not yet", res$out)), out = res$out))
}

# 3. module project
proj <- file.path(module, "lesson-09-module-project", "project")
if (dir.exists(proj)) {
  cat("Module project\n")
  fresh_project()
  res1 <- run_script(file.path(proj, "solution.R"), as = "scripts/01-clean.R", label = "project solution")
  report("project solution runs", res1)
  file.copy(file.path(proj, "check-project.R"), file.path(work, "scripts", "check-project.R"), overwrite = TRUE)
  res2 <- run_script(file.path(proj, "check-project.R"), as = "scripts/check-project.R", label = "project check")
  report("project check passes", list(ok = res2$ok && any(grepl("checks passed", res2$out)) && !any(grepl("not yet", res2$out)), out = res2$out))
}

cat("\n", if (failures == 0L) "ALL TESTS PASSED" else paste(failures, "FAILURE(S)"), "\n", sep = "")
quit(status = if (failures == 0L) 0L else 1L)
