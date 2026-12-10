# Lesson 6.7: Keep it up to date: RECORDING SCRIPT
**Target length:** 12 minutes of finished video (about 600 words of narration, plus live typing, rendering and pauses) · **Files used:** `code/` step folders

## Before you record
- [ ] Open the project; load the files from the previous lesson's `code/end/` (or `start/` for this lesson); restart R
- [ ] Quarto 1.4 or later (dashboards need 1.4); R packages `quarto`, `readr`, `dplyr`, `stringr`, `here` installed; one test render succeeded
- [ ] The Module 5 reports exist in `output/reports/` (run `Rscript scripts/05-render-reports.R` once, about 40 seconds)
- [ ] Expected facts: 847 cases, 12 weeks (W35 to W46), peak W42; Borno 276 (32.6%), 6 deaths; as of W40: 397 cases; as of W44: 738 cases
- [ ] A browser window open beside the editor, showing the page you will build
- [ ] Rendering a dashboard takes a few seconds, the whole site about 10: speak over the wait, do not cut away

---

## [0:00] Hook
**SCREEN:** A calendar with a Monday circled.
**SAY:** "Every Monday: the new data, the reports, the site. If that is ten steps, someone will forget one. So it is one command."

## [1:30] Step 1: one script
**TYPE:** (step-01-one-script) the `scripts/06-build-site.R` header, `copy_reports()`, `quarto_render`, `write_nojekyll()`, the summary line.
**DO:** Run it with the fake or real reports from before.
**SAY:** "Copy the PDFs, build the site, add the nojekyll file. The week comes from the command line, as in module five."

## [4:30] Step 2: the reports too
**TYPE:** (step-02-the-reports-too) the `system2` call.
**DO:** Delete `output/reports/` and run the script; the reports appear.
**SAY:** "We do not copy the module five code. We run the script we already have, as a command. If it fails, we say so and go on."

## [7:00] Step 3: check and exit
**TYPE:** (step-03-check-and-exit) `check_links()`, the summary, `quit(status = 1)`.
**DO:** Delete one PDF from `site/reports/` just before the render step (or break a link); show exit status 1.
**SAY:** "The last line tells you in one second: seven reports, no broken links. And the exit status tells the computer. Zero is good, one is bad. In module seven, this is how GitHub will know to send you an email."

## [10:00] The weekly routine
**SCREEN:** A short list.
**SAY:** "New data file. One command. Open docs slash index dot html and look. Publish the docs folder. Fifteen minutes, every Monday, instead of an afternoon."

## [11:30] Recap
**SAY:** "Module six: a dashboard, a reports page, a website, a build command. Next, the project."

## Ending
**SAY:** "That is lesson 6.7. Do the exercise, and check your work with the script."
