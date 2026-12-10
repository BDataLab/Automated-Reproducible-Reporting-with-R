# Lesson 5.5: Choose the week: RECORDING SCRIPT
**Target length:** 11 minutes of finished video (about 550 words of narration, plus live typing, rendering and pauses) · **Files used:** `code/` step folders

## Before you record
- [ ] Open the project; load the files from the previous lesson's `code/end/` (or `start/` for this lesson); restart R
- [ ] Quarto 1.4 or later; R packages `quarto`, `purrr`, `readr`, `tibble`, `here` installed; one test render succeeded
- [ ] Expected facts: 847 cases, 12 weeks (W35 to W46); Borno 276 (32.6%), 6 deaths, CFR 2.2%; top LGA Maiduguri 117
- [ ] The PDF viewer open beside the editor, and a Terminal tab open in the project folder
- [ ] One report takes 5 to 6 seconds, seven take about 40 seconds: speak over the wait, do not cut away

---

## [0:00] Hook
**SCREEN:** A calendar; the boss asking "what did we know at week 40?".
**SAY:** "A report is a picture of a moment. If you can only make the latest one, you cannot answer: what did we know in week forty?"

## [1:30] Step 1: the week parameter
**TYPE:** (step-01-the-week-parameter) `week_to` in the YAML; `all_data <- filter(raw_data, epi_week <= params$week_to)`.
**DO:** `quarto render reports/sitrep.qmd -P week_to:2026-W40`.
**SAY:** "Weeks are text, and text sorts in the right order, so less than or equal works. As of week forty: fewer cases, and the peak has not happened yet."

## [4:30] Step 2: the banner
**TYPE:** (step-02-the-banner) `metadata = list(...)` and the extra arguments.
**SAY:** "The banner said week 46 whatever the week. Metadata overrides the YAML for one render: the subtitle and the period now follow the parameters."

## [7:00] A planned mistake
**DO:** Name a table column `week` instead of `week_to`; run `pmap()`; show the error.
**SAY:** "pmap passes columns by name. If the name does not match an argument, the function does not know what to do with it."

## [8:30] Step 3: a table of jobs
**TYPE:** (step-03-a-table-of-jobs).
**SAY:** "One row per report. Today: every state, one week. Tomorrow: add a column, or a row. The table is the plan."

## [10:00] Recap
**SAY:** "Two parameters, metadata for the banner, pmap for a table of jobs. Next: reports that do not break."

## Ending
**SAY:** "That is lesson 5.5. Do the exercise, and check your work with the script."
