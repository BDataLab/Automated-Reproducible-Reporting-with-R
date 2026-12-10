# Lesson 5.2: A report that adapts: RECORDING SCRIPT
**Target length:** 13 minutes of finished video (about 650 words of narration, plus live typing, rendering and pauses) · **Files used:** `code/` step folders

## Before you record
- [ ] Open the project; load the files from the previous lesson's `code/end/` (or `start/` for this lesson); restart R
- [ ] Quarto 1.4 or later; R packages `quarto`, `purrr`, `readr`, `tibble`, `here` installed; one test render succeeded
- [ ] Expected facts: 847 cases, 12 weeks (W35 to W46); Borno 276 (32.6%), 6 deaths, CFR 2.2%; top LGA Maiduguri 117
- [ ] The PDF viewer open beside the editor, and a Terminal tab open in the project folder
- [ ] One report takes 5 to 6 seconds, seven take about 40 seconds: speak over the wait, do not cut away

---

## [0:00] Hook
**SCREEN:** The report for Borno with a table that compares six states.
**SAY:** "A parameter changes the data. It does not change the words. This report still compares six states, for a state report that makes no sense. And it says the cases have fallen, even for Niger, where they are rising. A report that adapts changes the words too."

## [1:30] Step 1: one flag
**TYPE:** (step-01-one-flag) `is_all`; `eval: !expr is_all` on the state table, the incidence figure and the rates table.
**DO:** Render "All"; render Borno and show the missing tables.
**SAY:** "Is all: one TRUE or FALSE, made once. Eval with exclamation expr: run this chunk only when it is true. For All, nothing changes. For a state, the comparison tables disappear."

## [4:30] A planned mistake
**DO:** Add `label: tbl-state` back to the skipped chunk; render Borno; show the error `field 'content'`; fix.
**SAY:** "A table chunk with a label, and no output, breaks Quarto's filter. The message is cryptic. The fix: a pipe table with the id at the end of the caption. Same result, no label."

## [6:00] Step 2: the LGA table
**TYPE:** (step-02-the-lga-table) `top_lgas`, `tbl-lga`, and the place sentence.
**SAY:** "For a state, the interesting question is: which LGAs? The same pattern, with the opposite flag."

## [8:00] Step 3: state messages
**TYPE:** (step-03-state-messages) `state_messages()` in `R/report_helpers.R`; the key messages chunk.
**SAY:** "Five sentences about one state. Share of the country, incidence against the national rate, deaths and CFR with its interval, the peak and the top LGA."

## [10:30] Step 4: words that stay true
**TYPE:** (step-04-summary-and-signal) `intro`, the KPI chunk, the severity sentence, `peak_cases` and `last_cases`.
**SAY:** "The old sentence said: the number of cases has fallen since. Not for Niger. Now it says: the peak was in week 42 with 102 cases, and in the latest week there were 9. Always true."

## Ending
**SAY:** "That is lesson 5.2. Do the exercise, and check your work with the script."
