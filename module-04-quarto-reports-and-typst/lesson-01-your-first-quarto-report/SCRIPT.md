# Lesson 4.1: Your first Quarto report: RECORDING SCRIPT
**Target length:** 12 minutes of finished video (about 600 words of narration, plus live typing, rendering and pauses) · **Files used:** `code/` step folders

## Before you record
- [ ] Open the project; load the files from the previous lesson's `code/end/` (or `start/` for this lesson); restart R
- [ ] Quarto 1.4 or later and R packages ready; one test render succeeded
- [ ] Expected facts: 847 cases, 12 weeks (W35 to W46), peak W42 (102), Borno 276 (32.6%), CFR 3.7%
- [ ] The PDF viewer open beside the editor
- [ ] Renders take 5 to 10 seconds: speak over the wait, do not cut away

---

## [0:00] Hook
**SCREEN:** A Word report next to a PDF made from one text file.
**SAY:** "Every Monday somebody pastes numbers into Word. One number is old, and nobody notices. Today we build a report that cannot do that, because the report is made by code."

## [1:30] Step 1: the file and the header
**TYPE:** (step-01-text) File > New > Quarto Document; save as `reports/sitrep.qmd`; the YAML header and two lines of text.
**DO:** Press Render; show the PDF opening.
**SAY:** "Three dashes, a title, and format typst. Typst is the engine that makes the PDF. Underneath, the text is just text. Press Render, and there is the PDF."

## [4:00] Step 2: a chunk
**TYPE:** (step-02-first-chunk) the setup chunk and the table chunk.
**DO:** Render; point at the code in the PDF.
**SAY:** "A chunk starts with three backticks and the letter r. Quarto runs the code and puts what it makes in the report. The first chunk loads our Module 3 functions and the data. The second shows the table. Notice that the PDF shows the code too."

## [6:30] A planned mistake
**DO:** Change the data path to `data/clean/linelist.csv`; render; show the error `cannot open file`; fix it.
**SAY:** "A wrong file name stops the render, and Quarto tells us the line. Read the error from the bottom. Fix the name, render again."

## [8:00] Step 3: hide the code
**TYPE:** (step-03-hide-the-code) `execute: echo: false`; `#| include: false` on setup.
**DO:** Render; compare.
**SAY:** "A manager does not need our code. Echo false hides it in every chunk. Include false hides everything from the setup chunk: code and messages. Now the PDF is a report."

## [10:30] Recap
**SCREEN:** Slide: file, chunk, render.
**SAY:** "One text file. Chunks run the code. Render makes the PDF. Next lesson: numbers inside sentences."

## Ending
**SAY:** "That is lesson 4.1. Do the exercise, and check your work with the script."
