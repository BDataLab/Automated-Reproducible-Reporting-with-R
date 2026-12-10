# Lesson 6.4: A page for the reports: RECORDING SCRIPT
**Target length:** 12 minutes of finished video (about 600 words of narration, plus live typing, rendering and pauses) · **Files used:** `code/` step folders

## Before you record
- [ ] Open the project; load the files from the previous lesson's `code/end/` (or `start/` for this lesson); restart R
- [ ] Quarto 1.4 or later (dashboards need 1.4); R packages `quarto`, `readr`, `dplyr`, `stringr`, `here` installed; one test render succeeded
- [ ] The Module 5 reports exist in `output/reports/` (run `Rscript scripts/05-render-reports.R` once, about 40 seconds)
- [ ] Expected facts: 847 cases, 12 weeks (W35 to W46), peak W42; Borno 276 (32.6%), 6 deaths; as of W40: 397 cases; as of W44: 738 cases
- [ ] A browser window open beside the editor, showing the page you will build
- [ ] Rendering a dashboard takes a few seconds, the whole site about 10: speak over the wait, do not cut away

---

## [0:00] Hook
**SCREEN:** A dashboard with no way to reach the PDFs.
**SAY:** "The dashboard says what is happening. But the director also wants the report: the PDF. A site is a dashboard plus the documents behind it."

## [1:30] Step 1: copy the PDFs
**TYPE:** (step-01-copy-the-pdfs) `copy_reports()`.
**DO:** Run it; look at `site/reports/`.
**SAY:** "A web page can only link to files inside the site. So we copy the PDFs into it. And first we delete the old ones, so last week's report does not stay."

## [4:30] Step 2: the links table
**TYPE:** (step-02-the-links-table) `reports_table()`; the file `site/reports.qmd`.
**DO:** Render the page; click a link.
**SAY:** "The manifest from module five says what was made. We keep the ones that worked, and build one Markdown row per report. A link in Markdown: square brackets, round brackets."

## [8:00] A planned mistake
**DO:** Delete `site/reports/` and click a link; the browser says file not found.
**SAY:** "The page was fine. The file was not there. We will check links automatically in lesson 6.6."

## [9:00] Step 3: a button
**TYPE:** (step-03-a-button-on-the-dashboard) `nav-buttons` in the YAML.
**SAY:** "A dashboard has no menu, but it can have buttons. This one goes to the reports page."

## [11:00] Recap
**SAY:** "Copy, list, link. Next: one website."

## Ending
**SAY:** "That is lesson 6.4. Do the exercise, and check your work with the script."
