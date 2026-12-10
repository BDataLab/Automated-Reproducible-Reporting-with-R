# Lesson 7.4: When it fails: RECORDING SCRIPT
**Target length:** 12 minutes of finished video (about 600 words of narration, plus live typing, rendering and pauses) · **Files used:** `code/` step folders

## Before you record
- [ ] A GitHub account, and a TEST repository (public, so Actions and Pages are free) with the project of Module 6 pushed to it; Settings, Pages, Source: GitHub Actions (lesson 7.5)
- [ ] The project builds on your computer: `Rscript scripts/06-build-site.R` ends with `7 reports, 0 broken links`
- [ ] Expected facts: 847 cases, as of W44: 738 cases. A run takes several minutes the first time (it installs packages) and less after: note the real times
- [ ] A browser window open on the Actions tab, beside the editor
- [ ] **Not rehearsed by the author of these scripts:** the steps on GitHub were NOT run. Do a full dry run of each lesson on your test repository, note the real timings and any screen that has changed, and update the script
- [ ] Never show a token or a secret on screen

---

## [0:00] Hook
**SCREEN:** A red cross on a run.
**SAY:** "It will fail. A website is down, a file is missing, a package changes. What matters is that you find out, and quickly, and that the log tells you why."

## [1:30] Exit status
**SCREEN:** The end of `scripts/06-build-site.R`: `quit(status = 1)`.
**SAY:** "Remember the exit status from module six? Here is where it pays off. GitHub reads it. Zero: green. One: red, and everything after stops."

## [3:00] Step 1: time limit
**TYPE:** (step-01-time-limit) `timeout-minutes: 30`.
**SAY:** "A stuck job costs you the whole month's free minutes. Say how long is too long."

## [4:30] Step 2: the summary
**TYPE:** (step-02-step-summary) the script, then the step with `always()` and `$GITHUB_STEP_SUMMARY`.
**DO:** Run; open the run page.
**SAY:** "A file that GitHub shows on the page. We write a few lines of Markdown into it: how many reports, how many ok, and a table. You do not open a log to know how Monday went."

## [8:00] Step 3: keep the evidence
**TYPE:** (step-03-keep-the-logs) `upload-artifact` with `if: failure()`.
**SAY:** "When a build fails, the machine disappears. Save the manifest first, so you can see which report failed and why."

## [10:30] A planned mistake
**DO:** Build with the week `2026-W99`; show the red run, the summary and the artifact.
**SAY:** "A week that does not exist. Seven failed reports, a red cross, a summary that says so. This is what failing well looks like."

## [11:30] Recap
**SAY:** "Exit status, a time limit, a summary, an artifact. Next: publish."

## Ending
**SAY:** "That is lesson 7.4. Do the exercise, and check your work with the script."
