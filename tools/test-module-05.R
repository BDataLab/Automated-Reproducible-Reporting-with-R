# test-module-05.R
# Tests Module 5: every code snapshot renders (with its default parameters, and as a one-state report),
# the render scripts really make the PDFs and the manifest, every exercise solution passes its own check,
# every starter fails it, and the module project solution passes the project check.
# Needs Quarto (with its built-in Typst) and the R package "quarto". Takes 10 to 20 minutes.
# Run from the "course" folder:   Rscript tools/test-module-05.R
# Set KEEP_LOG=<path> to save the output of every run.

Sys.setenv(RENV_CONFIG_AUTOLOADER_ENABLED = "FALSE")
module   <- "module-05-parameterized-reporting"
template <- normalizePath("project-template")
m3_funcs <- normalizePath("module-03-epi-analysis/lesson-07-key-messages-and-report-tables/code/end/R/epi_functions.R")
logo     <- normalizePath("module-04-quarto-reports-and-typst/assets/logo.png")
work     <- file.path(tempdir(), "module05-test")
log_path <- Sys.getenv("KEEP_LOG", "")
failures <- 0L
if (nzchar(log_path)) unlink(log_path)

copy_into <- function(from_dir, to_dir) {
  if (!dir.exists(from_dir)) return(invisible())
  dir.create(to_dir, recursive = TRUE, showWarnings = FALSE)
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
  list(ok = status == 0L, status = status, out = out)
}
render <- function(args, label) run_cmd("quarto", c("render", shQuote("reports/sitrep.qmd"), "-M", "keep-typ:true", args), label)
report <- function(label, ok, out) {
  cat(if (ok) "  PASS " else "  FAIL ", label, "\n", sep = "")
  if (!ok) { failures <<- failures + 1L; cat(paste("      ", tail(out, 8)), sep = "\n") }
}
typ_text <- function(name = "sitrep") {
  f <- file.path(work, "reports", paste0(name, ".typ"))
  if (file.exists(f)) paste(readLines(f, warn = FALSE, encoding = "UTF-8"), collapse = "\n") else ""
}
has_file <- function(...) file.exists(file.path(work, ...))
states <- c("All", "Borno", "Enugu", "Kano", "Lagos", "Niger", "Rivers")
pdfs   <- function(week) file.path("output", "reports", paste0("sitrep_", week, "_", states, ".pdf"))

# ---- 1. every code snapshot ----
cat("Code snapshots\n")
for (lesson in list.dirs(module, recursive = FALSE)) {
  code <- file.path(lesson, "code")
  if (!dir.exists(code)) next
  L <- basename(lesson)
  for (snap in list.dirs(code, recursive = FALSE)) {
    S <- basename(snap); key <- paste0(L, "/", S)
    fresh_project(); copy_into(snap, work)
    if (!has_file("reports", "sitrep.qmd")) next
    qmd <- paste(readLines(file.path(work, "reports", "sitrep.qmd"), warn = FALSE, encoding = "UTF-8"), collapse = "\n")
    has_params <- grepl("\nparams:", qmd, fixed = TRUE)

    # (a) the default render
    res <- render(character(), paste(key, "default"))
    ok  <- res$ok && has_file("reports", "sitrep.pdf") && !any(grepl("^ERROR|error:", res$out))
    if (ok && S == "end") {
      typ <- typ_text()
      ok <- switch(L,
        "lesson-01-your-first-parameter"       = grepl("Area:", typ, fixed = TRUE),
        "lesson-02-a-report-that-adapts"       = grepl("<tbl-state>", typ, fixed = TRUE) && !grepl("<tbl-lga>", typ, fixed = TRUE) && grepl("<tbl-signal>", typ, fixed = TRUE),
        TRUE)
    }
    report(paste(key, "(default)"), ok, res$out)

    # (b) a one-state report: the end of each lesson, and every step of lesson 2
    if (has_params && (S == "end" || grepl("^lesson-02", L))) {
      fresh_project(); copy_into(snap, work)
      res <- render(c("-P", "state:Borno"), paste(key, "Borno"))
      ok  <- res$ok && has_file("reports", "sitrep.pdf")
      if (ok && L == "lesson-02-a-report-that-adapts" && S == "end") {
        typ <- typ_text()
        ok <- grepl("<tbl-lga>", typ, fixed = TRUE) && !grepl("<tbl-state>", typ, fixed = TRUE) && !grepl("<tbl-signal>", typ, fixed = TRUE) &&
              grepl("Maiduguri", typ, fixed = TRUE) && grepl("276 cases", typ, fixed = TRUE) && grepl("kpi(\"32.6%\"", typ, fixed = TRUE)
      }
      report(paste(key, "(state = Borno)"), ok, res$out)
    }

    # (c) the render script
    if (has_file("scripts", "05-render-reports.R") && (L == "lesson-03-render-from-r" || S == "end")) {
      fresh_project(); copy_into(snap, work)
      res <- run_cmd("Rscript", shQuote(file.path("scripts", "05-render-reports.R")), paste(key, "script"))
      ok <- res$ok
      if (L == "lesson-03-render-from-r") ok <- ok && (has_file("output", "reports", "sitrep_2026-W46_Borno.pdf") || has_file("reports", "sitrep_Borno.pdf"))
      if (L %in% c("lesson-04-one-report-per-state", "lesson-05-choose-the-week", "lesson-06-reports-that-do-not-break", "lesson-07-one-command"))
        ok <- ok && all(vapply(pdfs(if (L == "lesson-05-choose-the-week") "2026-W46" else "2026-W46"), has_file, TRUE))
      if (L %in% c("lesson-06-reports-that-do-not-break", "lesson-07-one-command")) {
        mf <- file.path(work, "output", "reports", "manifest.csv")
        ok <- ok && file.exists(mf) && { m <- read.csv(mf); nrow(m) == 7 && all(m$status == "ok") }
      }
      report(paste(key, "(script makes the reports)"), ok, res$out)
    }
  }
}

# ---- 1b. the safety features of the last lessons ----
cat("Safety and the command line\n")
l5 <- file.path(module, "lesson-05-choose-the-week", "code", "end")
l6 <- file.path(module, "lesson-06-reports-that-do-not-break", "code", "end")
l7 <- file.path(module, "lesson-07-one-command", "code", "end")
if (dir.exists(l5)) {                                   # a report as of an earlier week
  fresh_project(); copy_into(l5, work)
  ll <- read.csv(file.path(work, "data", "clean", "linelist_clean.csv"))
  n40 <- sum(ll$state == "Borno" & ll$epi_week <= "2026-W40")
  res <- render(c("-P", "state:Borno", "-P", "week_to:2026-W40"), "week 40")
  report("lesson 5.5: a report as of 2026-W40 counts only the cases up to that week", res$ok && grepl(sprintf("kpi(\"%d\"", n40), typ_text(), fixed = TRUE), res$out)
}
if (dir.exists(l6)) {
  fresh_project(); copy_into(l6, work)
  res <- render(c("-P", "state:Atlantis"), "unknown state")
  report("lesson 5.6: an unknown state stops the render with a clear message", !res$ok && any(grepl("Unknown state 'Atlantis'", res$out, fixed = TRUE)), res$out)
  res <- run_cmd("Rscript", c("-e", shQuote("source('R/render_helpers.R'); r <- render_report('Atlantis'); stopifnot(r$status == 'FAILED', is.na(r$file))")), "failed row")
  report("lesson 5.6: render_report() returns a FAILED row instead of stopping", res$ok, res$out)
}
if (dir.exists(l7)) {
  fresh_project(); copy_into(l7, work)
  res <- run_cmd("Rscript", c(shQuote(file.path("scripts", "05-render-reports.R")), "2026-W44"), "week argument")
  m <- tryCatch(read.csv(file.path(work, "output", "reports", "manifest.csv")), error = function(e) NULL)
  report("lesson 5.7: the week argument is used (7 reports for 2026-W44, exit status 0)",
         res$ok && any(grepl("Rendered 7 reports for 2026-W44", res$out)) && !is.null(m) && all(m$week_to == "2026-W44") && all(vapply(pdfs("2026-W44"), has_file, TRUE)), res$out)
  fresh_project(); copy_into(l7, work)
  res <- run_cmd("Rscript", c(shQuote(file.path("scripts", "05-render-reports.R")), "2026-W99"), "bad week")
  report("lesson 5.7: a bad week gives 7 failed reports and a non-zero exit status", !res$ok && any(grepl("0 ok, 7 failed", res$out)), res$out)
}

# ---- 2. exercises ----
cat("Exercises\n")
for (lesson in list.dirs(module, recursive = FALSE)) {
  ex <- file.path(lesson, "exercise")
  if (!file.exists(file.path(ex, "check.R"))) next
  for (kind in c("solution", "starter")) {
    fresh_project()
    copy_into(file.path(lesson, "code", "end"), work)
    copy_into(file.path(ex, "files"), file.path(work, "exercise-files"))
    if (kind == "solution") copy_into(file.path(ex, "solution-files"), file.path(work, "exercise-files"))
    dir.create(file.path(work, "scripts"), showWarnings = FALSE)
    src <- list.files(ex, pattern = paste0("^", kind, "\\."), full.names = TRUE)
    if (grepl("\\.qmd$", src)) file.copy(src, file.path(work, "reports", "exercise.qmd"), overwrite = TRUE)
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
  # the checker must FAIL on the lesson 5.7 files (no project additions yet)
  fresh_project()
  copy_into(file.path(module, "lesson-07-one-command", "code", "end"), work)
  dir.create(file.path(work, "scripts"), showWarnings = FALSE)
  file.copy(file.path(proj, "check-project.R"), file.path(work, "scripts", "check-project.R"), overwrite = TRUE)
  res2 <- run_cmd("Rscript", shQuote(file.path("scripts", "check-project.R")), "project check, nothing added")
  report("project check fails before the project work is done", any(grepl("not yet", res2$out)) || !res2$ok, res2$out)
}

cat("\n", if (failures == 0L) "ALL TESTS PASSED" else paste(failures, "FAILURE(S)"), "\n", sep = "")
if (failures > 0L) quit(status = 1)
