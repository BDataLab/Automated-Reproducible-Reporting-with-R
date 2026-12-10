# report_helpers.R
# Small helpers for the Quarto report (Module 4).
#
# SIMULATED DATA: state and LGA names are real places, but every case is invented.

# A row of KPI boxes. Returns raw Typst for a Quarto chunk with  results: asis
kpi_row <- function(values, labels) {
  boxes <- paste0('kpi("', values, '", "', labels, '")', collapse = ", ")
  paste0("```{=typst}\n#grid(columns: (1fr,) * ", length(values), ", gutter: 8pt, ", boxes, ")\n```")
}
