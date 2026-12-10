# Lesson 5.1: Your first parameter: RECORDING SCRIPT
**Target length:** 11 minutes of finished video (about 550 words of narration, plus live typing, rendering and pauses) · **Files used:** `code/` step folders

## Before you record
- [ ] Open the project; load the files from the previous lesson's `code/end/` (or `start/` for this lesson); restart R
- [ ] Quarto 1.4 or later; R packages `quarto`, `purrr`, `readr`, `tibble`, `here` installed; one test render succeeded
- [ ] Expected facts: 847 cases, 12 weeks (W35 to W46); Borno 276 (32.6%), 6 deaths, CFR 2.2%; top LGA Maiduguri 117
- [ ] The PDF viewer open beside the editor, and a Terminal tab open in the project folder
- [ ] One report takes 5 to 6 seconds, seven take about 40 seconds: speak over the wait, do not cut away

---

## [0:00] Hook
**SCREEN:** A folder with eleven copies of the same report, one per state.
**SAY:** "Eleven reports, eleven copies, eleven chances to forget to update one. We want one report that can be about any state. For that, it needs a parameter."

## [1:30] Step 1: the params block
**TYPE:** (step-01-params-block) `params:` and `state: "All"`; the line `**Area:** `r params$state``.
**DO:** Render.
**SAY:** "Params is a list in the YAML header. Name: state. Default: All. In the report, params dollar state gives the value. The PDF says Area, All."

## [4:00] Step 2: filter the data
**TYPE:** (step-02-filter-the-data) the `all_data` and `linelist` lines.
**DO:** Render; then in the Terminal `quarto render reports/sitrep.qmd -P state:Borno`.
**SAY:** "If the state is All, we keep every case. Otherwise we keep that state. Now watch: P, state, colon, Borno. 276 cases. Same file, different report."

## [7:00] A planned mistake
**DO:** Render with `-P state:borno` (lower case).
**SAY:** "Zero cases, and a strange report. The value must match the data exactly. We cannot trust a person to type it right, so in lesson 5.6 the report will check."

## [8:30] Step 3: show the area
**TYPE:** (step-03-show-the-area) `area` and the scope line.
**SAY:** "Always say what the report is about, on the first page. Area, and the weeks."

## [10:00] Recap
**SAY:** "A parameter: a name and a default in the YAML, params dollar name in the code, dash capital P on the command line. Next: a report that adapts to its parameter."

## Ending
**SAY:** "That is lesson 5.1. Do the exercise, and check your work with the script."
