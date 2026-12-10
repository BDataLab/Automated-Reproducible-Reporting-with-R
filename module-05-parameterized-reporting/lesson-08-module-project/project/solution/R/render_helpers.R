# render_helpers.R
# Render the situation report for one area. Used by scripts/05-render-reports.R.
#
# SIMULATED DATA: state and LGA names are real places, but every case is invented.

library(here)
library(quarto)
library(tibble)

# the file name: sitrep_<last week>_<area>.pdf
report_name <- function(state, week_to) {
  paste0("sitrep_", week_to, "_", state, ".pdf")
}

# render the report for one state ("All" = the whole country).
# It never stops the loop: it returns ONE ROW saying whether the report worked.
render_report <- function(state, week_to = "2026-W46", first_week = "2026-W35", top_n = 5, out_dir = here("output", "reports")) {
  dir.create(out_dir, recursive = TRUE, showWarnings = FALSE)
  file  <- report_name(state, week_to)
  start <- Sys.time()
  error <- tryCatch({
    quarto_render(
      input          = here("reports", "sitrep.qmd"),
      execute_params = list(state = state, week_to = week_to, top_n = top_n),
      metadata       = list(
        subtitle = paste0(if (state == "All") "All states" else state, ": simulated outbreak line list, ", first_week, " to ", week_to),
        period   = paste(first_week, "to", week_to)
      ),
      output_file    = file,
      quiet          = TRUE
    )
    file.rename(here("reports", file), file.path(out_dir, file))
    NA_character_
  }, error = function(e) strsplit(conditionMessage(e), "\n")[[1]][1])
  secs   <- round(as.numeric(difftime(Sys.time(), start, units = "secs")), 1)
  status <- if (is.na(error)) "ok" else "FAILED"
  cat(sprintf("%-8s %-7s %5.1f s\n", state, status, secs))
  tibble(state = state, week_to = week_to, file = if (is.na(error)) file else NA_character_,
         status = status, seconds = secs, error = error)
}
