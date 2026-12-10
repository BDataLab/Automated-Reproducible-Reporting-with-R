# scripts/05-render-reports.R
# Render the situation report from R.

library(here)
library(quarto)

quarto_render(
  input          = here("reports", "sitrep.qmd"),
  execute_params = list(state = "Borno"),
  output_file    = "sitrep_Borno.pdf"
)
