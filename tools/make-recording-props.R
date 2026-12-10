# Builds the "messy folder" props used in lesson 1.1 (run from the course folder):
#   Rscript tools/make-recording-props.R
# All content is simulated. The files exist only so you can open the folder in
# File Explorer and take a screenshot of a realistic mess.
suppressPackageStartupMessages({library(readr); library(writexl); library(officer)})

out <- file.path("recording-props", "01-messy-folder")
dir.create(out, recursive = TRUE, showWarnings = FALSE)

raw <- read_csv(file.path("project-template", "data", "raw", "linelist_2026-W40.csv"),
                col_types = cols(.default = col_character()), show_col_types = FALSE)

# --- messy Excel files -------------------------------------------------------
write_xlsx(raw,                    file.path(out, "data_NEW_copy(2).xlsx"))
write_xlsx(head(raw, 60),          file.path(out, "data_NEW.xlsx"))
write_xlsx(head(raw, 40),          file.path(out, "data_OLD_DONT_USE.xlsx"))
write_xlsx(head(raw, 80),          file.path(out, "weekly_cases_Kano_fixed_final.xlsx"))
write_xlsx(list(Sheet1 = head(raw, 20), `Sheet1 (2)` = head(raw, 25)),
           file.path(out, "charts_data_v3_REAL.xlsx"))

# --- messy Word reports -------------------------------------------------------
make_docx <- function(name, note) {
  d <- read_docx() |>
    body_add_par("Weekly Outbreak Report (SIMULATED DATA, for training)", style = "heading 1") |>
    body_add_par(note, style = "Normal") |>
    body_add_par("TODO: paste the new table here. Check the Kano numbers again!!", style = "Normal")
  print(d, target = file.path(out, name))
}
make_docx("report_final.docx",         "First version. Numbers from Monday.")
make_docx("report_final_v2.docx",      "Fixed the Lagos typo.")
make_docx("report_final_v7.docx",      "Charts pasted from Excel again.")
make_docx("report_final_v7_REAL.docx", "THIS is the real one. Do not send report_final_v7.docx.")
make_docx("report_final_v7_REAL_sent.docx", "Sent to the manager at 11:58.")

# --- a few leftovers: charts and a PDF ---------------------------------------
png(file.path(out, "chart_FINAL_fixed.png"), width = 800, height = 500)
barplot(c(12, 18, 9, 22, 15), names.arg = c("Borno", "Enugu", "Kano", "Lagos", "Rivers"),
        main = "Cases (simulated)", col = "grey60")
dev.off()
file.copy(file.path("recording-props", "02-finished-products", "sitrep-national-2026-W46.pdf"),
          file.path(out, "sitrep_Monday_sent(1).pdf"), overwrite = TRUE)

cat("Wrote", length(list.files(out)), "files to", out, "\n")
