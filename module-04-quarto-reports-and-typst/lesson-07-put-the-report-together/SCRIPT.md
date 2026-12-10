# Lesson 4.7: Put the report together: RECORDING SCRIPT
**Target length:** 13 minutes of finished video (about 650 words of narration, plus live typing, rendering and pauses) · **Files used:** `code/` step folders

## Before you record
- [ ] Open the project; load the files from the previous lesson's `code/end/` (or `start/` for this lesson); restart R
- [ ] Quarto 1.4 or later and R packages ready; one test render succeeded
- [ ] Expected facts: 847 cases, 12 weeks (W35 to W46), peak W42 (102), Borno 276 (32.6%), CFR 3.7%
- [ ] The PDF viewer open beside the editor
- [ ] Renders take 5 to 10 seconds: speak over the wait, do not cut away

---

## [0:00] Hook
**SCREEN:** A 5-page PDF thumbnail row.
**SAY:** "Everything we built is now one document. Today we make it fit the page, and make the text react to the data."

## [1:30] Step 1: page breaks
**TYPE:** (step-01-page-breaks).
**DO:** Render; scroll the pages.
**SAY:** "Typst 0.11 cannot keep a heading with its paragraph, so a heading can end up alone at the bottom. We solve it by hand: a page break before Place, Severity and Trend."

## [4:00] A planned mistake
**DO:** Remove one page break; render; point at the lonely heading; add it back.
**SAY:** "See it: a heading at the foot of the page and its table on the next. Page breaks fix it."

## [5:30] Step 2: alert text
**TYPE:** (step-02-alert-text).
**SAY:** "An if inside inline code. If no state is flagged, it says no state. If Niger is flagged, it says Niger. The sentence tells the truth whatever the data say."

## [8:00] Step 3: the signal table
**TYPE:** (step-03-signal-table).
**SAY:** "A table with latest week, average before, ratio, and YES or no. Niger: 28 against 13, ratio 2.2."

## [10:00] Step 4: the appendix
**TYPE:** (step-04-appendix).
**SAY:** "The last page holds the warning that the data are simulated, and the method. Never send numbers without saying where they come from."

## Ending
**SAY:** "That is lesson 4.7. Do the exercise, and check your work with the script."
