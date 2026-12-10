# Lesson 4.2: Numbers in the text: RECORDING SCRIPT
**Target length:** 12 minutes of finished video (about 600 words of narration, plus live typing, rendering and pauses) · **Files used:** `code/` step folders

## Before you record
- [ ] Open the project; load the files from the previous lesson's `code/end/` (or `start/` for this lesson); restart R
- [ ] Quarto 1.4 or later and R packages ready; one test render succeeded
- [ ] Expected facts: 847 cases, 12 weeks (W35 to W46), peak W42 (102), Borno 276 (32.6%), CFR 3.7%
- [ ] The PDF viewer open beside the editor
- [ ] Renders take 5 to 10 seconds: speak over the wait, do not cut away

---

## [0:00] Hook
**SCREEN:** A sentence with a wrong number, circled.
**SAY:** "Typing 847 into a report is a promise that it will still be right next week. It will not. Let the code write the number."

## [1:30] Step 1: compute once
**TYPE:** (step-01-values) total, n_weeks, first_week, last_week, by_state, top_state.
**SAY:** "All the numbers live in the setup chunk. If the data change, they change."

## [4:00] Step 2: inline code
**TYPE:** (step-02-inline) the Summary sentence.
**DO:** Render; read the sentence aloud.
**SAY:** "Backtick, r, space, the name, backtick. Quarto replaces it with the value. 847, Borno, 276. Nothing typed by hand."

## [6:30] A planned mistake
**DO:** Write `r totl` with a typo; render; show the error; fix.
**SAY:** "A typo in an inline name gives object not found, and the render stops. This is good: a wrong number never reaches the PDF."

## [7:30] Step 3: key messages
**TYPE:** (step-03-key-messages) the chunk with `results: asis`.
**DO:** Render.
**SAY:** "Our Module 3 function writes five sentences. results asis means: treat this as text. paste zero adds a dash in front, which Markdown reads as a bullet."

## [10:30] Recap
**SAY:** "Compute once, write with inline code, bullets with results asis. Next: figures."

## Ending
**SAY:** "That is lesson 4.2. Do the exercise, and check your work with the script."
