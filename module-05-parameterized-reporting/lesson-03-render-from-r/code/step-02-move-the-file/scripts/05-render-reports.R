# scripts/05-render-reports.R
# Render the situation report from R.

library(here)
library(quarto)

state <- "Borno"
file  <- paste0("sitrep_2026-W46_", state, ".pdf")

quarto_render(
  input          = here("reports", "sitrep.qmd"),
  execute_params = list(state = state),
  output_file    = file
)

# Quarto saves the PDF next to the .qmd file: move it to its own folder
dir.create(here("output", "reports"), recursive = TRUE, showWarnings = FALSE)
file.rename(here("reports", file), here("output", "reports", file))
cat("Saved output/reports/", file, "\n", sep = "")
