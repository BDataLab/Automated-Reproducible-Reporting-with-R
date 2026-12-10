# Lesson 4.5: Your first Typst template: RECORDING SCRIPT
**Target length:** 14 minutes of finished video (about 700 words of narration, plus live typing, rendering and pauses) · **Files used:** `code/` step folders

## Before you record
- [ ] Open the project; load the files from the previous lesson's `code/end/` (or `start/` for this lesson); restart R
- [ ] Quarto 1.4 or later and R packages ready; one test render succeeded
- [ ] Expected facts: 847 cases, 12 weeks (W35 to W46), peak W42 (102), Borno 276 (32.6%), CFR 3.7%
- [ ] The PDF viewer open beside the editor
- [ ] Renders take 5 to 10 seconds: speak over the wait, do not cut away

---

## [0:00] Hook
**SCREEN:** The Module 3 report and a branded one.
**SAY:** "A template is a layout you write once. Every report you make after that looks the same, with no work."

## [1:30] Step 1: two files
**TYPE:** (step-01-template-files) the two files and the YAML `template-partials`.
**DO:** Render.
**SAY:** "Two files. The template defines a function that sets up the page. The show file calls it, and passes the title, the organisation and the period from our YAML. The dollar signs are Quarto's way to say: put the value here."

## [4:30] Step 2: header and footer
**TYPE:** (step-02-header-and-footer).
**DO:** Render; scroll to page 2.
**SAY:** "The header shows from page 2 on. The footer says Page X of Y. Context lets Typst read the page counter at the right moment."

## [7:00] A planned mistake
**DO:** Move the `set page(header...)` below the title block; render; page 1 is blank; move it back.
**SAY:** "A set page after content makes Typst start a new page, so page one is empty. Always set the page first."

## [9:00] Step 3: headings and captions
**TYPE:** (step-03-headings-and-captions).
**SAY:** "A show rule restyles every first-level heading: colour, size, and a line under it."

## [11:30] Step 4: tables
**TYPE:** (step-04-table-style).
**SAY:** "A set table rule: a line under the header, a pale fill on the header row, thin lines between rows."

## Ending
**SAY:** "That is lesson 4.5. Do the exercise, and check your work with the script."
