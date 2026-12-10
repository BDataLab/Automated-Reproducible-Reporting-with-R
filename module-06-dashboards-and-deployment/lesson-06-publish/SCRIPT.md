# Lesson 6.6: Put it on the web: RECORDING SCRIPT
**Target length:** 13 minutes of finished video (about 650 words of narration, plus live typing, rendering and pauses) · **Files used:** `code/` step folders

## Before you record
- [ ] Open the project; load the files from the previous lesson's `code/end/` (or `start/` for this lesson); restart R
- [ ] Quarto 1.4 or later (dashboards need 1.4); R packages `quarto`, `readr`, `dplyr`, `stringr`, `here` installed; one test render succeeded
- [ ] The Module 5 reports exist in `output/reports/` (run `Rscript scripts/05-render-reports.R` once, about 40 seconds)
- [ ] Expected facts: 847 cases, 12 weeks (W35 to W46), peak W42; Borno 276 (32.6%), 6 deaths; as of W40: 397 cases; as of W44: 738 cases
- [ ] A browser window open beside the editor, showing the page you will build
- [ ] Rendering a dashboard takes a few seconds, the whole site about 10: speak over the wait, do not cut away

---

## [0:00] Hook
**SCREEN:** `docs/index.html` open from the hard disk, then a web address.
**SAY:** "Right now only you can see the site. To put it on the web, you give the folder to a computer that is always on. Because ours is only files, that is easy, and free."

## [1:30] What a static site is
**SCREEN:** The folder `docs/`.
**SAY:** "No server program, no database. Just files. Anyone who gives files to a browser can host it."

## [3:00] Step 1: nojekyll
**TYPE:** (step-01-nojekyll) `write_nojekyll()`.
**SAY:** "GitHub Pages has a habit of processing folders. An empty file called dot nojekyll says: do not. Publish what is there."

## [4:30] Step 2: check the links
**TYPE:** (step-02-check-links) `check_links()`.
**DO:** Run it; then delete one PDF from `docs/reports/` and run it again; it lists the missing file.
**SAY:** "Every link in every page. Does the file exist? If not, one row. A site with a broken link looks careless, so a computer checks, every time."

## [8:00] Step 3: data up to
**TYPE:** (step-03-data-up-to) the value box.
**SAY:** "A dashboard without a date is a rumour. Show the week."

## [9:00] GitHub Pages and Netlify
**SCREEN:** GitHub, Settings, Pages (use a throwaway repository); then the Netlify Drop page.
**SAY:** "On GitHub: push the project, then Settings, Pages, branch main, folder slash docs. Or, with no GitHub: drag the docs folder onto Netlify Drop. A minute later, a web address."
**SAY:** "Remember: this is simulated data. Publish it only to show the course. Never publish real case data this way: it is open to the world."

## [12:00] Recap
**SAY:** "Static files, a nojekyll file, a link check, a date. Next: the whole thing, in one command."

## Ending
**SAY:** "That is lesson 6.6. Do the exercise, and check your work with the script."
