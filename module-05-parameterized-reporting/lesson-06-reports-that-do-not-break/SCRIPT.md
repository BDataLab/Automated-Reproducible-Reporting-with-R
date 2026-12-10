# Lesson 5.6: Reports that do not break: RECORDING SCRIPT
**Target length:** 13 minutes of finished video (about 650 words of narration, plus live typing, rendering and pauses) · **Files used:** `code/` step folders

## Before you record
- [ ] Open the project; load the files from the previous lesson's `code/end/` (or `start/` for this lesson); restart R
- [ ] Quarto 1.4 or later; R packages `quarto`, `purrr`, `readr`, `tibble`, `here` installed; one test render succeeded
- [ ] Expected facts: 847 cases, 12 weeks (W35 to W46); Borno 276 (32.6%), 6 deaths, CFR 2.2%; top LGA Maiduguri 117
- [ ] The PDF viewer open beside the editor, and a Terminal tab open in the project folder
- [ ] One report takes 5 to 6 seconds, seven take about 40 seconds: speak over the wait, do not cut away

---

## [0:00] Hook
**SCREEN:** A loop of seven renders; the fifth turns red and the rest never run.
**SAY:** "Seven reports, one bad parameter. Do you want zero reports, and a cryptic error? Or six good reports, and a clear note about the bad one?"

## [1:30] Step 1: check the parameters
**TYPE:** (step-01-check-the-parameters) the known states and weeks; two `stop()` calls.
**DO:** `quarto render reports/sitrep.qmd -P state:Atlantis`; read the message.
**SAY:** "Check before the slow work. Say what is wrong, and what is allowed. Anyone who reads this message knows what to do."

## [4:30] Step 2: keep going
**TYPE:** (step-02-keep-going) `tryCatch()` and the returned row.
**DO:** `render_report("Atlantis")`; show the FAILED row.
**SAY:** "Try, catch. If the render fails, we do not stop: we record the failure. Every job gives back a row: ok or failed, and why."

## [7:30] A planned mistake
**DO:** Move `file.rename` outside the `tryCatch()`; run with a bad state; show the loop stopping.
**SAY:** "The rename ran on a file that does not exist, outside the safety net, and stopped the loop. Everything that can fail must be inside."

## [9:00] Step 3: the manifest
**TYPE:** (step-03-the-manifest) `write_csv()`.
**DO:** Open the CSV.
**SAY:** "A manifest: a list of what was made, with the status and the time. Tomorrow someone asks: was the Niger report made? Open the manifest."

## [11:00] Recap
**SAY:** "Check early, catch failures, keep a list. Next: one command for everything."

## Ending
**SAY:** "That is lesson 5.6. Do the exercise, and check your work with the script."
