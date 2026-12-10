# build-steps.R
# Builds the step-by-step code files for the lessons from ONE master script (01-clean.master.R),
# so every snapshot is consistent. Run from the "course" folder:   Rscript tools/build-steps.R
#
# For each lesson that has steps it writes, inside <module>/<lesson>/code/:
#   start.R            the script as it stands at the START of the lesson
#   step-NN-name.R     the script after each step (cumulative: you can jump in at any step)
#   end.R              the script at the END of the lesson (the same as the last step)

master <- readLines("tools/01-clean.master.R", encoding = "UTF-8")
module <- "module-01-from-messy-files-to-tidy-data"

# split the master into blocks at the "#@ lesson | step" marker lines
is_marker <- grepl("^#@ ", master)
idx <- which(is_marker)
blocks <- lapply(seq_along(idx), function(i) {
  from <- idx[i]; to <- if (i < length(idx)) idx[i + 1] - 1 else length(master)
  parts <- trimws(strsplit(sub("^#@ ", "", master[from]), "\\|")[[1]])
  body <- master[(from + 1):to]
  while (length(body) && body[length(body)] == "") body <- body[-length(body)]   # trim trailing blanks
  list(lesson = parts[1], step = parts[2], body = body)
})

lessons <- unique(vapply(blocks, `[[`, "", "lesson"))
written <- 0L
for (L in lessons) {
  dir <- file.path(module, L, "code")
  unlink(list.files(dir, pattern = "^(start|end|step-.*)[.]R$", full.names = TRUE))
  dir.create(dir, recursive = TRUE, showWarnings = FALSE)
  before <- character()      # everything from earlier lessons
  current <- character()     # earlier lessons + this lesson so far
  for (b in blocks) {
    if (b$lesson == L) break
    before <- c(before, b$body, "")
  }
  current <- before
  writeLines(if (length(before)) before else "# (empty file: you start from nothing)", file.path(dir, "start.R"))
  for (b in blocks[vapply(blocks, function(x) x$lesson == L, TRUE)]) {
    current <- c(current, b$body, "")
    writeLines(current, file.path(dir, paste0(b$step, ".R")))
    written <- written + 1L
    last <- current
  }
  writeLines(last, file.path(dir, "end.R"))
}
cat("Built", written, "step files for", length(lessons), "lessons\n")
