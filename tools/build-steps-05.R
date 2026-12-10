# build-steps-05.R
# Builds the step folders for Module 5 from ONE master script (05-reports.master.txt).
# Run from the "course" folder:   Rscript tools/build-steps-05.R
#
# The master has blocks that start with a marker line:
#   #@ lesson | step | file | id
#   lesson : the lesson folder name
#   step   : the step name (a step may have several blocks)
#   file   : "qmd"   -> reports/sitrep.qmd
#            "tpl"   -> reports/typst-template.typ
#            "show"  -> reports/typst-show.typ
#            "rhelp" -> R/report_helpers.R
#            "rrender" -> R/render_helpers.R,  "script" -> scripts/05-render-reports.R
#   Lessons whose name starts with "lesson-00" are applied but NOT written (the starting point).
#   An optional 5th field  before=<id>  puts a NEW block just before the block <id>.
#   id     : names the block. A later block with the SAME file and id REPLACES the earlier one
#            in the same place (a body that is just "#-" deletes it).
#
# For each lesson it writes, inside <module>/<lesson>/code/, one folder per snapshot:
#   start/        the files as they stand at the START of the lesson (may be empty)
#   step-NN-name/ the files after that step (cumulative: you can jump in at any step)
#   end/          the files at the END of the lesson
# Each folder holds R/epi_functions.R and/or scripts/03-analysis.R.

master <- readLines("tools/05-reports.master.txt", encoding = "UTF-8")
module <- "module-05-parameterized-reporting"
targets <- c(qmd = file.path("reports", "sitrep.qmd"), tpl = file.path("reports", "typst-template.typ"),
             show = file.path("reports", "typst-show.typ"), rhelp = file.path("R", "report_helpers.R"),
             rrender = file.path("R", "render_helpers.R"), script = file.path("scripts", "05-render-reports.R"))

idx <- which(grepl("^#@ ", master))
blocks <- lapply(seq_along(idx), function(i) {
  from <- idx[i]; to <- if (i < length(idx)) idx[i + 1] - 1 else length(master)
  parts <- trimws(strsplit(sub("^#@ ", "", master[from]), "\\|")[[1]])
  body <- if (to > from) master[(from + 1):to] else character()
  while (length(body) && body[length(body)] == "") body <- body[-length(body)]
  before <- if (length(parts) >= 5) sub("^before=", "", parts[5]) else NA_character_
  list(lesson = parts[1], step = parts[2], file = parts[3], id = parts[4], before = before, body = body)
})

# state: for each file, an ordered list of blocks (named by id)
state <- list(qmd = list(), tpl = list(), show = list(), rhelp = list(), rrender = list(), script = list())
apply_block <- function(state, b) {
  cur <- state[[b$file]]
  if (b$id %in% names(cur)) {
    if (identical(b$body, "#-")) cur[[b$id]] <- NULL else cur[[b$id]] <- b$body
  } else if (!is.na(b$before) && b$before %in% names(cur)) {
    pos <- match(b$before, names(cur))
    new <- list(b$body); names(new) <- b$id
    cur <- c(cur[seq_len(pos - 1)], new, cur[pos:length(cur)])
  } else {
    cur[[b$id]] <- b$body
  }
  state[[b$file]] <- cur
  state
}
render <- function(blocks_of_file) {
  if (!length(blocks_of_file)) return(NULL)
  out <- character()
  for (b in blocks_of_file) out <- c(out, b, "")
  out[-length(out)]
}
write_snapshot <- function(dir, state) {
  dir.create(dir, recursive = TRUE, showWarnings = FALSE)
  for (f in names(targets)) {
    txt <- render(state[[f]])
    if (is.null(txt)) next
    path <- file.path(dir, targets[[f]])
    dir.create(dirname(path), recursive = TRUE, showWarnings = FALSE)
    writeLines(txt, path, useBytes = TRUE)
  }
}

lessons <- unique(vapply(blocks, `[[`, "", "lesson"))
n_steps <- 0L
for (L in lessons) {
  codedir <- file.path(module, L, "code")
  unlink(codedir, recursive = TRUE, force = TRUE)
  if (startsWith(L, "lesson-00")) { for (b in blocks) if (b$lesson == L) state <- apply_block(state, b); next }
  write_snapshot(file.path(codedir, "start"), state)
  steps <- unique(vapply(blocks[vapply(blocks, function(b) b$lesson == L, TRUE)], `[[`, "", "step"))
  for (S in steps) {
    for (b in blocks) if (b$lesson == L && b$step == S) state <- apply_block(state, b)
    write_snapshot(file.path(codedir, S), state)
    n_steps <- n_steps + 1L
  }
  write_snapshot(file.path(codedir, "end"), state)
}
cat("Built", n_steps, "steps for", length(lessons), "lessons\n")
