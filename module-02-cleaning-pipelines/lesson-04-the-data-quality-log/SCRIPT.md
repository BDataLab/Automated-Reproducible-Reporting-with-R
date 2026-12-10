# Lesson 2.4: The data-quality log: RECORDING SCRIPT
**Target length:** 11 minutes of finished video (about 550 words of narration, plus live typing, running code and pauses) · **Files used:** `code/step-01-quality-function/`, `step-02-log-all-weeks/`, `step-03-save-and-rank/`

## Before you record
- [ ] Load `lesson-03/code/end/` files; restart R; run the pipeline so `raw_weeks` exists
- [ ] Expected: W40 73 problems, W42 72, W39 58; 12 rows in the log
- [ ] Have a slide with the sentence: 'What was wrong, and how often?'

---

## [0:00] Hook
**SCREEN:** Slide with the question.
**SAY:**
"Our pipeline fixes problems. But silently. A manager asks: how messy was last week? We cannot answer. Today we build a log."

## [1:00] Step 1: the function
**TYPE:** (step-01-quality-function) `valid_states` and `quality_log`.
**DO:** Run `quality_log(raw_weeks[[6]])`; read the row for W40.
**SAY:**
"quality_log takes a raw file. It builds a one-row table with counts. Duplicates: rows minus distinct case IDs. State names fixed: states not in our valid list. Sex recoded: values that are not already Female or Male. And so on: day-first dates, missing ages, impossible ages, blanks. Each count is sum of a condition: TRUE counts as one."

## [5:00] Step 2: log all weeks
**TYPE:** (step-02-log-all-weeks).
**DO:** Print; scroll.
**SAY:**
"map applies quality_log to every raw week, list_rbind stacks the twelve rows. Here is our log: one row per file. Look at the W42 row: five duplicate cases."

## [7:00] A planned mistake
**DO:** `quality_log(clean)` on purpose (add `source_file`); show zeros; undo.
**SAY:**
"If I accidentally give the function the CLEAN table, everything is zero. Because the problems are gone. The log must look at raw data. Remember that."

## [8:00] Step 3: save and rank
**TYPE:** (step-03-save-and-rank).
**SAY:**
"Save with write_csv into the output folder. And rank: add up each row, sort, show the top three. W40 has seventy-three problems, W42 seventy-two, W39 fifty-eight. Now we can tell the team where to look."

## [10:00] Recap
**SCREEN:** Recap slide.
**SAY:**
"A log turns invisible fixing into visible information. Next: stop the pipeline when something is really wrong."
