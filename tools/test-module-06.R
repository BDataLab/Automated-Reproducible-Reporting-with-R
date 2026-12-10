# test-module-06.R
# Tests Module 6: every code snapshot renders (dashboard, reports page, website), the helpers work,
# the build script really makes the site (with real reports), every exercise solution passes its own check,
# every starter fails it, and the module project solution passes the project check.
# Needs Quarto and the R package "quarto". Takes 10 to 15 minutes.
# Run from the "course" folder:   Rscript tools/test-module-06.R
# Set KEEP_LOG=<path> to save the output of every run.

Sys.setenv(RENV_CONFIG_AUTOLOADER_ENABLED = "FALSE")
module   <- "module-06-dashboards-and-deployment"
m5       <- "module-05-parameterized-reporting"
template <- normalizePath("project-template")
m3_funcs <- normalizePath("module-03-epi-analysis/lesson-07-key-messages-and-report-tables/code/end/R/epi_functions.R")
logo     <- normalizePath("module-04-quarto-reports-and-typst/assets/logo.png")
m5_end   <- normalizePath(file.path(m5, "lesson-07-one-command", "code", "end"))
work     <- file.path(tempdir(), "module06-test")
log_path <- Sys.getenv("KEEP_LOG", "")
failures <- 0L
if (nzchar(log_path)) unlink(log_path)

copy_into <- function(from_dir, to_dir) {
  if (!dir.exists(from_dir)) return(invisible())
  dir.create(to_dir, recursive = TRUE, showWarnings = FALSE)
  file.copy(list.files(from_dir, full.names = TRUE, all.files = TRUE, no.. = TRUE), to_dir, recursive = TRUE, overwrite = TRUE)
}
fresh_project <- function() {                 # the course project + Module 3 functions + the Module 5 end files + the logo
  unlink(work, recursive = TRUE, force = TRUE)
  suppressWarnings(dir.create(work))
  copy_into(template, work)
  file.copy(m3_funcs, file.path(work, "R"), overwrite = TRUE)
  copy_into(m5_end, work)
  file.copy(logo, file.path(work, "reports", "logo.png"), overwrite = TRUE)
}
fake_reports <- function(week = "2026-W46") {  # 7 tiny fake PDFs and a manifest, so the site can be tested fast
  states <- c("All", "Borno", "Enugu", "Kano", "Lagos", "Niger", "Rivers")
  d <- file.path(work, "output", "reports"); dir.create(d, recursive = TRUE, showWarnings = FALSE)
  files <- paste0("sitrep_", week, "_", states, ".pdf")
  for (f in files) writeLines("%PDF-1.4 fake", file.path(d, f))
  write.csv(data.frame(state = states, week_to = week, file = files, status = "ok", seconds = 5, error = NA), file.path(d, "manifest.csv"), row.names = FALSE)
  s <- file.path(work, "site", "reports"); dir.create(s, recursive = TRUE, showWarnings = FALSE)   # as copy_reports() would
  file.copy(file.path(d, files), s, overwrite = TRUE)
}
run_cmd <- function(cmd, args, label) {
  old <- setwd(work); on.exit(setwd(old), add = TRUE)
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

# ---- 1. every code snapshot ----
cat("Code snapshots\n")
for (lesson in list.dirs(module, recursive = FALSE)) {
  code <- file.path(lesson, "code")
  if (!dir.exists(code)) next
  L <- basename(lesson)
  for (snap in list.dirs(code, recursive = FALSE)) {
    S <- basename(snap); key <- paste0(L, "/", S)
    fresh_project(); copy_into(snap, work); fake_reports()
    if (!has_file("site", "index.qmd")) next
    has_yml <- has_file("site", "_quarto.yml")

    if (has_yml) {
      res <- run_cmd("quarto", c("render", "site"), paste(key, "site"))
      ok  <- res$ok && has_file("docs", "index.html") && (!has_file("site", "reports.qmd") || has_file("docs", "reports.html"))
    } else {
      res <- run_cmd("quarto", c("render", shQuote("site/index.qmd")), paste(key, "dashboard"))
      ok  <- res$ok && has_file("site", "index.html")
      if (ok && has_file("site", "reports.qmd")) {
        res2 <- run_cmd("quarto", c("render", shQuote("site/reports.qmd")), paste(key, "reports page"))
        ok <- res2$ok && has_file("site", "reports.html")
        res$out <- c(res$out, res2$out)
      }
    }
    page <- if (has_yml) read_txt("docs", "index.html") else read_txt("site", "index.html")
    if (ok && S == "end") ok <- switch(L,
      "lesson-01-first-dashboard"     = grepl("value-box", page, fixed = TRUE) && grepl("Peak week", page, fixed = TRUE) && grepl("847", page, fixed = TRUE),
      "lesson-02-layout"              = grepl("Details", page, fixed = TRUE) && grepl("By age and sex", page, fixed = TRUE),
      "lesson-03-one-tab-per-state"   = grepl("Borno", page, fixed = TRUE) && grepl("276 cases", page, fixed = TRUE),
      "lesson-04-the-reports-page"    = grepl("reports.html", page, fixed = TRUE) && grepl("sitrep_2026-W46_Borno.pdf", read_txt("site", "reports.html"), fixed = TRUE),
      "lesson-05-the-website"         = grepl("navbar", read_txt("docs", "reports.html"), fixed = TRUE) && grepl("SIMULATED DATA", read_txt("docs", "reports.html"), fixed = TRUE) && has_file("docs", "reports", "sitrep_2026-W46_Borno.pdf"),
      "lesson-06-publish"             = grepl("Data up to", page, fixed = TRUE),
      TRUE)
    report(paste(key, if (has_yml) "(site)" else "(dashboard)"), ok, res$out)

    # the week parameter (lesson 3 onward): a dashboard as of an earlier week counts only those cases
    if (S == "end" && grepl("week_to", read_txt("site", "index.qmd"), fixed = TRUE)) {
      fresh_project(); copy_into(snap, work); fake_reports()
      args <- if (has_yml) c("render", "site", "-P", "week_to:2026-W40") else c("render", shQuote("site/index.qmd"), "-P", "week_to:2026-W40")
      res <- run_cmd("quarto", args, paste(key, "week 40"))
      page <- if (has_yml) read_txt("docs", "index.html") else read_txt("site", "index.html")
      report(paste(key, "(week_to = 2026-W40 shows 397 cases)"), res$ok && grepl("397", page, fixed = TRUE) && !grepl("847", page, fixed = TRUE), res$out)
    }

    # the helpers
    if (has_file("R", "site_helpers.R") && S == "end") {
      fresh_project(); copy_into(snap, work); fake_reports()
      code_r <- switch(L,
        "lesson-04-the-reports-page" = "source('R/site_helpers.R'); n <- copy_reports(); stopifnot(n == 7, file.exists('site/reports/sitrep_2026-W46_Borno.pdf')); m <- read_csv('output/reports/manifest.csv', show_col_types = FALSE); t <- reports_table(m); stopifnot(length(t) == 9, grepl('Borno', t[4]))",
        "lesson-06-publish"          = "source('R/site_helpers.R'); copy_reports(); quarto::quarto_render('site', quiet = TRUE); write_nojekyll(); stopifnot(file.exists('docs/.nojekyll')); b <- check_links(); print(b); stopifnot(nrow(b) == 0); writeLines('<a href=\"nothing.html\">x</a>', 'docs/bad.html'); b <- check_links(); stopifnot(nrow(b) == 1, b$link == 'nothing.html')",
        NULL)
      if (!is.null(code_r)) {
        res <- run_cmd("Rscript", c("-e", shQuote(code_r)), paste(key, "helpers"))
        report(paste(key, "(helpers work)"), res$ok, res$out)
      }
    }

    # the build script
    if (has_file("scripts", "06-build-site.R") && L == "lesson-07-keep-it-up-to-date") {
      fresh_project(); copy_into(snap, work)
      real <- S != "step-01-one-script"                   # step 1 does not make the reports: give it fakes
      if (!real) fake_reports()
      res <- run_cmd("Rscript", c(shQuote(file.path("scripts", "06-build-site.R")), "2026-W44"), paste(key, "build script"))
      ok  <- res$ok && has_file("docs", "index.html") && has_file("docs", ".nojekyll") && has_file("docs", "reports", "sitrep_2026-W44_Borno.pdf") || (!real && res$ok && has_file("docs", "index.html"))
      if (real) ok <- ok && grepl("738", read_txt("docs", "index.html"), fixed = TRUE) && grepl("sitrep_2026-W44_Niger.pdf", read_txt("docs", "reports.html"), fixed = TRUE)
      if (S == "end") ok <- ok && any(grepl("built in .* 7 reports, 0 broken links", res$out))
      report(paste(key, "(build script makes the site for 2026-W44)"), ok, res$out)
    }
  }
}

# ---- 1b. the exit status of the build script ----
cat("Exit status\n")
l7 <- file.path(module, "lesson-07-keep-it-up-to-date", "code", "end")
if (dir.exists(l7)) {
  fresh_project(); copy_into(l7, work)
  res <- run_cmd("Rscript", c(shQuote(file.path("scripts", "06-build-site.R")), "2026-W99"), "bad week")
  report("lesson 6.7: a bad week gives a non-zero exit status or a clear failure line", !res$ok || any(grepl("Some reports failed", res$out)), res$out)
}

# ---- 2. exercises ----
cat("Exercises\n")
for (lesson in list.dirs(module, recursive = FALSE)) {
  ex <- file.path(lesson, "exercise")
  if (!file.exists(file.path(ex, "check.R"))) next
  for (kind in c("solution", "starter")) {
    fresh_project(); fake_reports()
    copy_into(file.path(lesson, "code", "end"), work)
    copy_into(file.path(ex, "files"), file.path(work, "exercise-site"))
    dir.create(file.path(work, "scripts"), showWarnings = FALSE)
    src <- list.files(ex, pattern = paste0("^", kind, "[.]"), full.names = TRUE)
    if (grepl("[.]qmd$", src)) file.copy(src, file.path(work, "site", "exercise.qmd"), overwrite = TRUE)
    else if (grepl("[.]yml$", src)) file.copy(src, file.path(work, "exercise-site", "_quarto.yml"), overwrite = TRUE)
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
  # the checker must FAIL on the lesson 6.7 files (no project additions yet)
  fresh_project()
  copy_into(file.path(module, "lesson-07-keep-it-up-to-date", "code", "end"), work)
  dir.create(file.path(work, "scripts"), showWarnings = FALSE)
  file.copy(file.path(proj, "check-project.R"), file.path(work, "scripts", "check-project.R"), overwrite = TRUE)
  res2 <- run_cmd("Rscript", shQuote(file.path("scripts", "check-project.R")), "project check, nothing added")
  report("project check fails before the project work is done", any(grepl("not yet", res2$out)) || !res2$ok, res2$out)
}

cat("\n", if (failures == 0L) "ALL TESTS PASSED" else paste(failures, "FAILURE(S)"), "\n", sep = "")
if (failures > 0L) quit(status = 1)
