# Lesson 2.6: Summaries and the answer key: RECORDING SCRIPT
**Target length:** 9 minutes of finished video (about 450 words of narration, plus live typing, running code and pauses) · **Files used:** `code/step-01-weekly-summary/`, `step-02-compare-summary/`, `step-03-save-everything/`

## Before you record
- [ ] Load `lesson-05/code/end/` files; restart R
- [ ] Expected: 63 rows match; `Pipeline done: 847 clean cases in 12 weeks saved to output/`
- [ ] Have `output/` empty so students see the files appear

---

## [0:00] Hook
**SCREEN:** An empty table slide: week, state, cases, deaths.
**SAY:**
"The data are clean, checked, logged. Time for the numbers the manager wants: cases and deaths, by week and state."

## [1:00] Step 1: summarise
**TYPE:** (step-01-weekly-summary).
**SAY:**
"group_by week and state, summarise: cases is n, the number of rows in each group; deaths is the sum of the rows where outcome equals Died. na.rm equals TRUE, because some outcomes are missing. Without it, one missing value would turn the whole sum into NA. I show the rows for week forty."

## [3:30] Step 2: compare with the key
**TYPE:** (step-02-compare-summary).
**SAY:**
"The official summary is a file. I read it, and keep our weeks that appear in it. all.equal asks if two tables are the same, stopifnot stops if not. Sixty-three rows, identical."

## [5:30] A planned mistake
**DO:** Temporarily compare `weekly_summary` directly. (With 12 weeks only, it still passes; explain that with W47 later it would fail.) Restore.
**SAY:**
"I remove the filter and compare everything. Why does it fail? Our table may have more weeks than the key. Fix: filter to the key's weeks, then compare. Compare like with like."

## [7:00] Step 3: save everything
**TYPE:** (step-03-save-everything).
**DO:** Open `output/` in the Files pane.
**SAY:**
"Create the output folder. Write the cleaned line list and the weekly summary. One last line prints a summary of the run: eight hundred forty-seven clean cases, twelve weeks, saved."

## [8:30] Recap
**SCREEN:** Recap slide.
**SAY:**
"A summary, proof it matches, and files saved. Next: week 47 arrives, and it is not like the others."
