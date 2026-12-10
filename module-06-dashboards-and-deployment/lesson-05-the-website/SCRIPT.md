# Lesson 6.5: One website: RECORDING SCRIPT
**Target length:** 11 minutes of finished video (about 550 words of narration, plus live typing, rendering and pauses) · **Files used:** `code/` step folders

## Before you record
- [ ] Open the project; load the files from the previous lesson's `code/end/` (or `start/` for this lesson); restart R
- [ ] Quarto 1.4 or later (dashboards need 1.4); R packages `quarto`, `readr`, `dplyr`, `stringr`, `here` installed; one test render succeeded
- [ ] The Module 5 reports exist in `output/reports/` (run `Rscript scripts/05-render-reports.R` once, about 40 seconds)
- [ ] Expected facts: 847 cases, 12 weeks (W35 to W46), peak W42; Borno 276 (32.6%), 6 deaths; as of W40: 397 cases; as of W44: 738 cases
- [ ] A browser window open beside the editor, showing the page you will build
- [ ] Rendering a dashboard takes a few seconds, the whole site about 10: speak over the wait, do not cut away

---

## [0:00] Hook
**SCREEN:** Two HTML files and a folder of PDFs, not connected.
**SAY:** "A dashboard, a page, seven PDFs. Three things. A website is the same things, with a menu, and one command to build them."

## [1:30] Step 1: the project file
**TYPE:** (step-01-the-project-file) `site/_quarto.yml`: `project`, `type: website`, `output-dir: ../docs`.
**DO:** In the Terminal: `quarto render site`; look at `docs/`.
**SAY:** "One small file, and the folder becomes a project. Output dir: where the finished site goes. We use docs, one level up. We will see why in a moment."

## [4:30] Step 2: the navbar
**TYPE:** (step-02-the-navbar) `website:` with `title` and `navbar`; `format: html`.
**DO:** Render; open `docs/reports.html`.
**SAY:** "A title, and a navbar: two items, each a file and the words on the button. The dashboard keeps its own top bar, so it uses its buttons."

## [7:00] Step 3: a footer
**TYPE:** (step-03-a-footer) `page-footer`.
**SAY:** "Our data is simulated. Say so on every page. If someone shares one page, the warning goes with it."

## [8:30] A planned mistake
**DO:** Change `output-dir` to `docs`; render; a folder `site/docs/` appears.
**SAY:** "The output folder is relative to the file that names it. Dot dot slash goes up one level. Always look where the files went."

## [10:00] Recap
**SAY:** "A project file, an output folder, a menu. Next: the internet."

## Ending
**SAY:** "That is lesson 6.5. Do the exercise, and check your work with the script."
