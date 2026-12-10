# Lesson 4.6: Brand the report: RECORDING SCRIPT
**Target length:** 14 minutes of finished video (about 700 words of narration, plus live typing, rendering and pauses) · **Files used:** `code/` step folders

## Before you record
- [ ] Open the project; load the files from the previous lesson's `code/end/` (or `start/` for this lesson); restart R
- [ ] Quarto 1.4 or later and R packages ready; one test render succeeded
- [ ] Expected facts: 847 cases, 12 weeks (W35 to W46), peak W42 (102), Borno 276 (32.6%), CFR 3.7%
- [ ] The PDF viewer open beside the editor
- [ ] Renders take 5 to 10 seconds: speak over the wait, do not cut away

---

## [0:00] Hook
**SCREEN:** A plain report and a branded one.
**SAY:** "A manager looks at page one for ten seconds. Give them the number, the title and your name on it."

## [1:30] Step 1: the banner
**TYPE:** (step-01-banner).
**DO:** Render.
**SAY:** "A block with a teal fill and white text: organisation in capitals, title, subtitle, period."

## [3:30] Step 2: the logo
**TYPE:** (step-02-logo); copy `logo.png` into `reports/`.
**SAY:** "An image next to the template. A small white box keeps the logo readable on the teal."

## [5:30] A planned mistake
**DO:** Remove `logo.png`; render; show `file not found`; copy it back.
**SAY:** "Typst looks for the picture relative to the template. No picture, no PDF."

## [7:00] Step 3: KPI boxes
**TYPE:** (step-03-kpi-boxes) kpi in the template; `kpi_row` in `R/report_helpers.R`.
**DO:** Render.
**SAY:** "Typst draws one box per number. The R helper builds the Typst for us from two vectors. results asis sends it straight to the PDF. The numbers still come from our objects: nothing typed."

## [10:30] Step 4: the callout
**TYPE:** (step-04-callouts).
**SAY:** "Three colons, a callout class, a title. Everything inside lands in a shaded box."

## Ending
**SAY:** "That is lesson 4.6. Do the exercise, and check your work with the script."
