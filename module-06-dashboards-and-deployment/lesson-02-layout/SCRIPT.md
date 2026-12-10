# Lesson 6.2: Layout: tabs and pages: RECORDING SCRIPT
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
**SCREEN:** A dashboard with everything on one screen: crowded.
**SAY:** "The easy mistake is to show everything. A dashboard has one screen. Choose what goes first, and put the rest behind a tab or a page."

## [1:30] Step 1: side by side
**TYPE:** (step-01-side-by-side) a table chunk next to the epi curve.
**SAY:** "Two chunks in one row: two cards, side by side. For a table in a dashboard we use kable with format html."

## [4:00] Step 2: tabs
**TYPE:** (step-02-tabs) `### Column {.tabset}`; a second chunk with the age-sex pyramid.
**DO:** Render; click the tabs.
**SAY:** "Tabset: the cards become tabs. The title of the card is the name of the tab. Same space, twice the content."

## [7:00] Step 3: pages
**TYPE:** (step-03-two-pages) `# Overview` before the first row; `# Details` and a row with the tabs.
**SAY:** "One hash is a page. Overview: what everyone needs. Details: for those who want more. The director reads page one."

## [9:30] A planned mistake
**DO:** Remove `format = "html"` from `kable`; render; the table shows `|---|`.
**SAY:** "Wrong table format. A dashboard is a web page: html."

## [11:00] Recap
**SAY:** "Rows, columns, tabs, pages. Next: one tab per state, without copying anything."

## Ending
**SAY:** "That is lesson 6.2. Do the exercise, and check your work with the script."
