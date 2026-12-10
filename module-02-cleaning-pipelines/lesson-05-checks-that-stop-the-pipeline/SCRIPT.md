# Lesson 2.5: Checks that stop the pipeline: RECORDING SCRIPT
**Target length:** 12 minutes of finished video (about 600 words of narration, plus live typing, running code and pauses) · **Files used:** `code/step-01-validate-function/`, `step-02-use-the-guard/`, `step-03-test-the-guard/`

## Before you record
- [ ] Load `lesson-04/code/end/` files; restart R
- [ ] Expected: `All data checks passed`; broken copy message with Kanoo and sex
- [ ] Have `?stop` ready, do not open unless asked

---

## [0:00] Hook
**SCREEN:** Slide: a nice chart with a hidden error.
**SAY:**
"The most dangerous report is one that looks right and is wrong. Today we teach our pipeline to refuse to continue when the data are not fit to use."

## [1:30] Step 1: the guard function
**TYPE:** (step-01-validate-function).
**SAY:**
"validate_linelist takes the clean table. It builds a list of problems. Each line says: if something is wrong, give a message; otherwise give nothing. Is any case ID repeated? Is any state not in our valid list? Is sex anything other than Female, Male or missing? Ages out of range? Dates that could not be read? Onset after report date? At the end, if the list is not empty, stop, and print all the problems. Otherwise, hand the data back."

## [5:30] Step 2: use the guard
**TYPE:** (step-02-use-the-guard).
**DO:** Run; point at `All data checks passed`.
**SAY:**
"In the pipeline, after cleaning, one line: linelist gets validate_linelist of linelist. If all is well, nothing happens. I add a message so we see that it ran."

## [7:30] Step 3: does it really work?
**TYPE:** (step-03-test-the-guard).
**DO:** Run; read the message aloud.
**SAY:**
"A guard that never fires is useless, so we test it. I make a copy, called broken. I spoil two things: a state called Kanoo, and a sex value X. I call the guard inside try, so the script keeps going, and print the message. Both problems are listed, together. That is what we wanted."

## [10:00] Warning
**SCREEN:** Slide: 'Test your guard on a broken copy'.
**SAY:**
"Notice that we used a copy. We never spoil the real data. And later you may delete this test from the pipeline and keep it in a separate test script."

## [11:00] Recap
**SCREEN:** Recap slide.
**SAY:**
"Collect problems, stop once, test the guard. Next: summaries, and proof against the answer key."
