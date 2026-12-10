# Lesson 7.7: Before you push: RECORDING SCRIPT
**Target length:** 11 minutes of finished video (about 550 words of narration, plus live typing, rendering and pauses) · **Files used:** `code/` step folders

## Before you record
- [ ] A GitHub account, and a TEST repository (public, so Actions and Pages are free) with the project of Module 6 pushed to it; Settings, Pages, Source: GitHub Actions (lesson 7.5)
- [ ] The project builds on your computer: `Rscript scripts/06-build-site.R` ends with `7 reports, 0 broken links`
- [ ] Expected facts: 847 cases, as of W44: 738 cases. A run takes several minutes the first time (it installs packages) and less after: note the real times
- [ ] A browser window open on the Actions tab, beside the editor
- [ ] **Not rehearsed by the author of these scripts:** the steps on GitHub were NOT run. Do a full dry run of each lesson on your test repository, note the real timings and any screen that has changed, and update the script
- [ ] Never show a token or a secret on screen

---

## [0:00] Hook
**SCREEN:** A list of five failed runs in a row.
**SAY:** "Five pushes to fix one typo. Each push is a minute of waiting. On your own computer the same mistakes cost seconds."

## [1:30] Step 1: the checker first
**TYPE:** (step-01-lint-first) the header and the first step.
**SAY:** "Argument: the week, optional. Step one: the checker. If the workflow file is bad, stop here."

## [3:30] Step 2: the build
**TYPE:** (step-02-run-the-build) the second step.
**DO:** Run with `2026-W44`.
**SAY:** "The same command the workflow will run, with the same week."

## [6:00] Step 3: the summary
**TYPE:** (step-03-the-summary) the third step.
**SAY:** "And the summary GitHub will show. Then: all good, you can push."

## [8:00] What it cannot tell you
**SCREEN:** A list: permissions, Pages setting, fonts, case of file names.
**SAY:** "The dry run is honest about its limits. It cannot test GitHub. The first run on GitHub is still a real test; watch it."

## [10:00] Recap
**SAY:** "Check, build, summary, all in one command. Next: the project."

## Ending
**SAY:** "That is lesson 7.7. Do the exercise, and check your work with the script."
