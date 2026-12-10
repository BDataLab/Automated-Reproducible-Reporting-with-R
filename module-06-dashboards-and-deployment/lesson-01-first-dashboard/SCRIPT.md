# Lesson 6.1: Your first dashboard: RECORDING SCRIPT
**Target length:** 11 minutes of finished video (about 550 words of narration, plus live typing, rendering and pauses) · **Files used:** `code/` step folders

## Before you record
- [ ] Open the project; load the files from the previous lesson's `code/end/` (or `start/` for this lesson); restart R
- [ ] Quarto 1.4 or later (dashboards need 1.4); R packages `quarto`, `readr`, `dplyr`, `stringr`, `here` installed; one test render succeeded
- [ ] The Module 5 reports exist in `output/reports/` (run `Rscript scripts/05-render-reports.R` once, about 40 seconds)
- [ ] Expected facts: 847 cases, 12 weeks (W35 to W46), peak W42; Borno 276 (32.6%), 6 deaths; as of W40: 397 cases; as of W44: 738 cases
- [ ] A browser window open beside the editor, showing the page you will build
- [ ] Rendering a dashboard takes a few seconds, the whole site about 10: speak over the wait, do not cut away

---

## [0:00] Hook
**SCREEN:** The Module 5 PDF next to a phone showing the same numbers.
**SAY:** "The report is for people who print. The director opens her phone. She wants four numbers and one chart, in ten seconds. That is a dashboard, and you can make one with the same tools."

## [1:30] Step 1: the file
**TYPE:** (step-01-a-dashboard-file) a new file `site/index.qmd`: the YAML with `format: dashboard`, the setup chunk, a row and one value box.
**DO:** Render. Open `site/index.html` in the browser.
**SAY:** "One line in the YAML: format dashboard. The file lives in a folder called site, so the data is one folder up: dot dot slash. A level-2 heading is a row. A chunk with content valuebox is a big number."

## [4:00] A planned mistake
**DO:** Change the path to `here("R", "epi_functions.R")`; render; show the error `cannot open the connection`.
**SAY:** "Here looks for the project root. But a folder with its own Quarto file is a small project, and here stops there. Inside site, we use dot dot slash. Simple, and it works everywhere."

## [5:30] Step 2: more boxes
**TYPE:** (step-02-more-boxes) Deaths, Case fatality rate, Peak week.
**SAY:** "The same chunk, four times. Title, icon, colour, value. The value can be any R expression: a count, a percent, a week."

## [8:00] Step 3: a chart
**TYPE:** (step-03-a-chart) `{height=20%}` on the first row; a second row with `epi_curve(linelist)`.
**SAY:** "Boxes on top, taking a fifth of the page. The chart under them, taking the rest. The chart is the function we wrote in Module 3: no new code."

## [10:00] Recap
**SAY:** "Format dashboard, rows, cards, value boxes. And dot dot slash. Next: tabs and pages."

## Ending
**SAY:** "That is lesson 6.1. Do the exercise, and check your work with the script."
