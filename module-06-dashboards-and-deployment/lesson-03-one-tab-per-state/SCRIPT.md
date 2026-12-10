# Lesson 6.3: One tab per state: RECORDING SCRIPT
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
**SCREEN:** Six copies of the same chart code, one per state.
**SAY:** "Six states. Six tabs. We could copy the chart six times. And in a month a seventh state appears. Or we write a loop, and the dashboard follows the data."

## [1:30] Step 1: a loop
**TYPE:** (step-01-a-loop) the page `# By state`, a row with `{.tabset}`, the loop.
**DO:** Render; click the six tabs.
**SAY:** "Results asis: the code prints Markdown, and Quarto reads it. A level-3 heading, three hashes, makes a tab. Then the chart, inside print. Then a blank line."

## [5:00] A planned mistake
**DO:** Remove `print()`; render; the tabs are empty.
**SAY:** "Inside a loop, R does not show a chart by itself. Print it."

## [6:30] Step 2: numbers
**TYPE:** (step-02-numbers-in-each-tab) the `sprintf` sentence.
**SAY:** "A tab with only a chart makes the reader count. A sentence tells her: Borno, 276 cases, 6 deaths. We build it from the data, so it is never wrong."

## [8:30] Step 3: the week
**TYPE:** (step-03-choose-the-week) `params:` with `week_to`; the filter in the setup chunk.
**DO:** Render with `-P week_to:2026-W40`; show 397 cases.
**SAY:** "Same idea as module five. A parameter, with a default. The dashboard can be as of any week."

## [11:00] Recap
**SAY:** "A loop that writes tabs, and a week parameter. Next: a page of links to the reports."

## Ending
**SAY:** "That is lesson 6.3. Do the exercise, and check your work with the script."
