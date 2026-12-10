# render_helpers.R
# Render the situation report for one area. Used by scripts/05-render-reports.R.
#
# SIMULATED DATA: state and LGA names are real places, but every case is invented.

library(here)
library(quarto)

# the file name: sitrep_<last week>_<area>.pdf
report_name <- function(state, week_to) {
  paste0("sitrep_", week_to, "_", state, ".pdf")
}

# render the report for one state ("All" = the whole country); returns the path of the PDF
render_report <- function(state, week_to = "2026-W46", out_dir = here("output", "reports")) {
  dir.create(out_dir, recursive = TRUE, showWarnings = FALSE)
  file  <- report_name(state, week_to)
  start <- Sys.time()
  cat("Rendering", state, "... ")
  quarto_render(
    input          = here("reports", "sitrep.qmd"),
    execute_params = list(state = state),
    output_file    = file,
    quiet          = TRUE
  )
  file.rename(here("reports", file), file.path(out_dir, file))
  cat("done in", round(as.numeric(difftime(Sys.time(), start, units = "secs")), 1), "s\n")
  file.path(out_dir, file)
}
