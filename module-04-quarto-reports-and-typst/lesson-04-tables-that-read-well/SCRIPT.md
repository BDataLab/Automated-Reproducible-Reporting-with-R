# Lesson 4.4: Tables that read well: RECORDING SCRIPT
**Target length:** 12 minutes of finished video (about 600 words of narration, plus live typing, rendering and pauses) · **Files used:** `code/` step folders

## Before you record
- [ ] Open the project; load the files from the previous lesson's `code/end/` (or `start/` for this lesson); restart R
- [ ] Quarto 1.4 or later and R packages ready; one test render succeeded
- [ ] Expected facts: 847 cases, 12 weeks (W35 to W46), peak W42 (102), Borno 276 (32.6%), CFR 3.7%
- [ ] The PDF viewer open beside the editor
- [ ] Renders take 5 to 10 seconds: speak over the wait, do not cut away

---

## [0:00] Hook
**SCREEN:** A raw R data frame print next to a clean table.
**SAY:** "Same numbers, two tables. One is for you. One is for your reader."

## [1:30] Step 1: kable
**TYPE:** (step-01-first-table).
**DO:** Render.
**SAY:** "kable turns a data frame into a table. It needs the knitr package, which we loaded in the setup chunk."

## [3:30] Step 2: names and alignment
**TYPE:** (step-02-nice-names).
**SAY:** "col names are the words in the header. Align: l, r, r: text on the left, numbers on the right, so the digits line up."

## [5:30] A planned mistake
**DO:** Give only two names for three columns; render; show the error; fix.
**SAY:** "Three columns, two names. The error says the lengths differ. Count your columns."

## [7:00] Step 3: label and reference
**TYPE:** (step-03-cross-reference).
**SAY:** "Exactly like figures, with tbl instead of fig."

## [8:30] Step 4: one combined table
**TYPE:** (step-04-combined-table).
**SAY:** "Managers want one table, not two. We join incidence and CFR by state, and write the interval as text: 7.1, bracket, 3.5 to 12.7. One row per state."

## [10:30] Recap
**SAY:** "kable, names, label, caption, reference. Next: the Typst template."

## Ending
**SAY:** "That is lesson 4.4. Do the exercise, and check your work with the script."
