# test-module-04.R
# Tests Module 4: every code snapshot renders to PDF with Quarto and Typst, every exercise solution
# passes its own check, every starter fails it, and the module project solution passes the project check.
# Needs Quarto (with its built-in Typst). Takes a few minutes: each render takes 5 to 10 seconds.
# Run from the "course" folder:   Rscript tools/test-module-04.R
# Set KEEP_LOG=<path> to save the output of every run.

Sys.setenv(RENV_CONFIG_AUTOLOADER_ENABLED = "FALSE")
module   <- "module-04-quarto-reports-and-typst"
template <- normalizePath("project-template")
m3_funcs <- normalizePath("module-03-epi-analysis/lesson-07-key-messages-and-report-tables/code/end/R/epi_functions.R")
logo     <- normalizePath(file.path(module, "assets", "logo.png"))
work     <- file.path(tempdir(), "module04-test")
log_path <- Sys.getenv("KEEP_LOG", "")
failures <- 0L
if (nzchar(log_path)) unlink(log_path)

copy_into <- function(from_dir, to_dir) {
  if (!dir.exists(from_dir)) return(invisible())
  file.copy(list.files(from_dir, full.names = TRUE, all.files = TRUE, no.. = TRUE), to_dir, recursive = TRUE, overwrite = TRUE)
}
fresh_project <- function() {                       # the course project + Module 3 functions + the logo
  unlink(work, recursive = TRUE, force = TRUE)
  suppressWarnings(dir.create(work))
  copy_into(template, work)
  file.copy(m3_funcs, file.path(work, "R"), overwrite = TRUE)
  dir.create(file.path(work, "reports"), showWarnings = FALSE)
  file.copy(logo, file.path(work, "reports", "logo.png"), overwrite = TRUE)
}
run_cmd <- function(cmd, args, label) {              # run a command inside the work folder
  old <- setwd(work); on.exit(setwd(old), add = TRUE)
  out <- suppressWarnings(system2(cmd, args, stdout = TRUE, stderr = TRUE))
  status <- attr(out, "status"); if (is.null(status)) status <- 0L
  if (nzchar(log_path)) cat("\n===== ", label, " =====\n", paste(out, collapse = "\n"), "\n", file = log_path, append = TRUE, sep = "")
  list(ok = status == 0L, out = out)
}
render <- function(qmd, label) run_cmd("quarto", c("render", shQuote(qmd), "-M", "keep-typ:true"), label)
report <- function(label, ok, out) {
  cat(if (ok) "  PASS " else "  FAIL ", label, "\n", sep = "")
  if (!ok) { failures <<- failures + 1L; cat(paste("      ", tail(out, 8)), sep = "\n") }
}
typ_text <- function(name = "sitrep") {
  f <- file.path(work, "reports", paste0(name, ".typ"))
  if (file.exists(f)) paste(readLines(f, warn = FALSE, encoding = "UTF-8"), collapse = "\n") else ""
}

# ---- 1. every code snapshot renders; the end of each lesson also shows what it should ----
expect_in_end <- c(
  "lesson-01-your-first-quarto-report"  = "Borno",
  "lesson-02-numbers-in-the-text"       = "847 cases",
  "lesson-03-figures-that-explain"      = "<fig-trend>",
  "lesson-04-tables-that-read-well"     = "<tbl-rates>",
  "lesson-05-your-first-typst-template" = "#let sitrep(",
  "lesson-06-brand-the-report"          = "kpi(\"847\"",
  "lesson-07-put-the-report-together"   = "Simulated data")
cat("Code snapshots\n")
for (lesson in list.dirs(module, recursive = FALSE)) {
  code <- file.path(lesson, "code")
  if (!dir.exists(code)) next
  for (snap in list.dirs(code, recursive = FALSE)) {
    key <- paste0(basename(lesson), "/", basename(snap))
    fresh_project()
    copy_into(snap, work)
    if (!file.exists(file.path(work, "reports", "sitrep.qmd"))) next     # an empty "start"
    res <- render("reports/sitrep.qmd", key)
    ok  <- res$ok && file.exists(file.path(work, "reports", "sitrep.pdf")) && !any(grepl("^ERROR|error:", res$out))
    if (ok && basename(snap) == "end") ok <- grepl(expect_in_end[[basename(lesson)]], typ_text(), fixed = TRUE)
    report(key, ok, res$out)
  }
}

# ---- 2. exercises ----
cat("Exercises\n")
for (lesson in list.dirs(module, recursive = FALSE)) {
  ex <- file.path(lesson, "exercise")
  if (!file.exists(file.path(ex, "check.R"))) next
  for (kind in c("solution", "starter")) {
    fresh_project()
    copy_into(file.path(lesson, "code", "end"), work)
    copy_into(file.path(ex, "files"), file.path(work, "reports"))
    if (kind == "solution") copy_into(file.path(ex, "solution-files"), file.path(work, "reports"))
    dir.create(file.path(work, "scripts"), showWarnings = FALSE)
    file.copy(file.path(ex, paste0(kind, ".qmd")), file.path(work, "reports", "exercise.qmd"), overwrite = TRUE)
    file.copy(file.path(ex, "check.R"), file.path(work, "scripts", "check-exercise.R"), overwrite = TRUE)
    res <- run_cmd("Rscript", shQuote(file.path("scripts", "check-exercise.R")), paste(basename(lesson), kind))
    if (kind == "solution") {
      report(paste(basename(lesson), "exercise solution"), res$ok && any(grepl("checks passed", res$out)) && !any(grepl("not yet", res$out)), res$out)
    } else {
      report(paste(basename(lesson), "starter fails its checks until you fill it in"), any(grepl("not yet", res$out)) || !res$ok, res$out)
    }
  }
}

# ---- 3. module project ----
proj <- file.path(module, "lesson-08-module-project", "project")
if (dir.exists(file.path(proj, "solution"))) {
  cat("Module project\n")
  fresh_project()
  copy_into(file.path(proj, "solution"), work)
  dir.create(file.path(work, "scripts"), showWarnings = FALSE)
  file.copy(file.path(proj, "check-project.R"), file.path(work, "scripts", "check-project.R"), overwrite = TRUE)
  res <- run_cmd("Rscript", shQuote(file.path("scripts", "check-project.R")), "project check")
  report("project solution passes the project check", res$ok && any(grepl("checks passed", res$out)) && !any(grepl("not yet", res$out)), res$out)
  # the checker must FAIL on the lesson 2.7 report (no project additions yet)
  fresh_project()
  copy_into(file.path(module, "lesson-07-put-the-report-together", "code", "end"), work)
  dir.create(file.path(work, "scripts"), showWarnings = FALSE)
  file.copy(file.path(proj, "check-project.R"), file.path(work, "scripts", "check-project.R"), overwrite = TRUE)
  res2 <- run_cmd("Rscript", shQuote(file.path("scripts", "check-project.R")), "project check, nothing added")
  report("project check fails before the project work is done", any(grepl("not yet", res2$out)) || !res2$ok, res2$out)
}

cat("\n", if (failures == 0L) "ALL TESTS PASSED" else paste(failures, "FAILURE(S)"), "\n", sep = "")
quit(status = if (failures == 0L) 0L else 1L)
