# Lesson 2.7: When the data surprise you: RECORDING SCRIPT
**Target length:** 12 minutes of finished video (about 600 words of narration, plus live typing, running code and pauses) · **Files used:** `start/`, `step-01-fix-state-spelling/`, `step-02-quarantine-bad-rows/`, `data/linelist_2026-W47.csv`

## Before you record
- [ ] Load `lesson-06/code/end/` files; restart R
- [ ] Copy `data/linelist_2026-W47.csv` into `data/raw/` BEFORE recording and run once to see the failure (do not show it yet)
- [ ] Expected failures: first `unknown state: Niger-`, then `onset date is after the report date in 2 row(s)`; final: 898 clean cases in 13 weeks
- [ ] Keep `output/` empty at the start

---

## [0:00] Hook
**SCREEN:** Slide: 'Week 47 arrived'.
**DO:** Show 13 files in `data/raw/`.
**SAY:**
"It is Monday. Week forty-seven has arrived. You run your pipeline. What do you expect? Let us see."

## [1:00] The first failure
**DO:** Run; show the red message.
**SAY:**
"I run the whole pipeline. It stops. Read the message: data checks failed, unknown state: Niger dash. This is not a disaster. This is the guard doing its job. Without it, Niger cases would have been counted under a state that does not exist, and no one would have noticed."

## [3:00] Diagnose
**DO:** `read_raw_week(week_file("2026-W47")) |> count(state)`; point at `Niger-State`.
**TYPE:** (step-01-fix-state-spelling) the new pattern.
**SAY:**
"Where does Niger dash come from? I look at the raw file: Niger dash State. My cleaning removed the word State but not the dash. The fix is in the pattern: instead of a space star, I allow spaces or dashes: open bracket, space, dash, close bracket, star."

## [5:30] The second failure
**DO:** `filter(linelist, onset_date > report_date)`; show CH-00851 and CH-00856.
**SAY:**
"Run again. A different message: the onset date is after the report date in two rows. A person cannot be reported before they get sick. Let me look at them."

## [7:00] Decide: stop or set aside?
**SCREEN:** Slide with two columns: STOP when / SET ASIDE when.
**SAY:**
"I have a choice. Stop the pipeline, and wait for the data to be corrected? Or set these two rows aside? Two rows out of fifty-four, clearly impossible, and the rest fine. I set them aside, but I never throw them away: they go into a file so someone can fix them at the source."

## [8:30] Step 2: quarantine
**TYPE:** (step-02-quarantine-bad-rows).
**DO:** Run. Point at `2 row(s) rejected` and at `898 clean cases in 13 weeks`. Open `output/rejected_rows.csv`.
**SAY:**
"A helper: split_bad_rows returns a list with two tables, good and bad. In the pipeline I call it, keep the good rows, write the bad ones to rejected_rows dot csv, and print how many. Then the guard runs on what is left."

## [10:30] Recap
**SCREEN:** Recap slide.
**SAY:**
"The guard noticed. We fixed one cause, quarantined another, and left a record. Next: the module project."
