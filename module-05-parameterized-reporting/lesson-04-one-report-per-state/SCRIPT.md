# Lesson 5.4: One report per state: RECORDING SCRIPT
**Target length:** 12 minutes of finished video (about 600 words of narration, plus live typing, rendering and pauses) · **Files used:** `code/` step folders

## Before you record
- [ ] Open the project; load the files from the previous lesson's `code/end/` (or `start/` for this lesson); restart R
- [ ] Quarto 1.4 or later; R packages `quarto`, `purrr`, `readr`, `tibble`, `here` installed; one test render succeeded
- [ ] Expected facts: 847 cases, 12 weeks (W35 to W46); Borno 276 (32.6%), 6 deaths, CFR 2.2%; top LGA Maiduguri 117
- [ ] The PDF viewer open beside the editor, and a Terminal tab open in the project folder
- [ ] One report takes 5 to 6 seconds, seven take about 40 seconds: speak over the wait, do not cut away

---

## [0:00] Hook
**SCREEN:** The Monday morning clock; a person copying a report seven times.
**SAY:** "Monday, nine o'clock. Seven reports. By hand: an hour, and one will be wrong. With a loop: forty seconds."

## [1:30] Step 1: a loop
**TYPE:** (step-01-a-loop) `states` from the data; `walk(states, render_report)`.
**DO:** Run; watch the files appear.
**SAY:** "The states come from the data, not from my head. Add All. Walk: for each state, render the report. Seven PDFs."

## [4:30] Step 2: progress
**TYPE:** (step-02-progress-messages) `cat()` and the timing.
**SAY:** "A silent minute feels like a crash. Say what you are doing, and how long it took."

## [6:30] A planned mistake
**DO:** Change `report_name()` to leave out the state; run; one PDF is left.
**SAY:** "Each report overwrote the one before. The name must hold what differs between the reports."

## [8:00] Step 3: a table of results
**TYPE:** (step-03-a-results-table) `tibble()` as the return value; `map() |> list_rbind()`.
**SAY:** "Walk throws results away. Map keeps them. Each render gives back one row; list r bind stacks them into one table. That table becomes the manifest in lesson 5.6."

## [10:30] Recap
**SAY:** "Seven reports from one loop. Next: choose the week."

## Ending
**SAY:** "That is lesson 5.4. Do the exercise, and check your work with the script."
