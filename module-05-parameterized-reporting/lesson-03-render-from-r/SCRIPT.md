# Lesson 5.3: Render from R: RECORDING SCRIPT
**Target length:** 12 minutes of finished video (about 600 words of narration, plus live typing, rendering and pauses) · **Files used:** `code/` step folders

## Before you record
- [ ] Open the project; load the files from the previous lesson's `code/end/` (or `start/` for this lesson); restart R
- [ ] Quarto 1.4 or later; R packages `quarto`, `purrr`, `readr`, `tibble`, `here` installed; one test render succeeded
- [ ] Expected facts: 847 cases, 12 weeks (W35 to W46); Borno 276 (32.6%), 6 deaths, CFR 2.2%; top LGA Maiduguri 117
- [ ] The PDF viewer open beside the editor, and a Terminal tab open in the project folder
- [ ] One report takes 5 to 6 seconds, seven take about 40 seconds: speak over the wait, do not cut away

---

## [0:00] Hook
**SCREEN:** A terminal with a long list of `quarto render` commands.
**SAY:** "We can render from the Terminal. But eleven commands, typed by hand, is not automation. We need to render from R, so that R can do it in a loop."

## [1:30] Step 1: quarto render
**TYPE:** (step-01-quarto-render) `library(quarto)` and `quarto_render(...)`.
**DO:** Install the package if needed; run the script; show `reports/sitrep_Borno.pdf`.
**SAY:** "quarto render, as a function. Input: the file. Execute params: a list. Output file: the name. Same result as the Terminal."

## [4:30] A planned mistake
**DO:** Set `output_file = "output/reports/x.pdf"`; run; show the error.
**SAY:** "The output file is a name, not a path. Quarto always saves next to the source. So we move it ourselves."

## [5:30] Step 2: move the file
**TYPE:** (step-02-move-the-file) the file name with the week, `dir.create`, `file.rename`.
**SAY:** "Sitrep, the week, the state. A name that sorts, and says what is inside. Then we move it to its own folder."

## [8:00] Step 3: a function
**TYPE:** (step-03-a-function) `R/render_helpers.R`; the script with `render_report("Borno")`.
**SAY:** "We will do this many times, so it becomes a function. State is the one thing that changes. The week has a default. The function gives back the path of the PDF."

## [10:30] Recap
**SAY:** "Quarto render from R, execute params, output file, move. Next: all the states in one loop."

## Ending
**SAY:** "That is lesson 5.3. Do the exercise, and check your work with the script."
