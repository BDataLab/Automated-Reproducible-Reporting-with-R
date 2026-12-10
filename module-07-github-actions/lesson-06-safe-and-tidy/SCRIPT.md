# Lesson 7.6: Safe and tidy: RECORDING SCRIPT
**Target length:** 13 minutes of finished video (about 650 words of narration, plus live typing, rendering and pauses) · **Files used:** `code/` step folders

## Before you record
- [ ] A GitHub account, and a TEST repository (public, so Actions and Pages are free) with the project of Module 6 pushed to it; Settings, Pages, Source: GitHub Actions (lesson 7.5)
- [ ] The project builds on your computer: `Rscript scripts/06-build-site.R` ends with `7 reports, 0 broken links`
- [ ] Expected facts: 847 cases, as of W44: 738 cases. A run takes several minutes the first time (it installs packages) and less after: note the real times
- [ ] A browser window open on the Actions tab, beside the editor
- [ ] **Not rehearsed by the author of these scripts:** the steps on GitHub were NOT run. Do a full dry run of each lesson on your test repository, note the real timings and any screen that has changed, and update the script
- [ ] Never show a token or a secret on screen

---

## [0:00] Hook
**SCREEN:** A pushed file with a red cross and a long wait.
**SAY:** "Every mistake in a workflow costs a push, a wait, and a red cross. A few of them are mistakes a computer can find in a second."

## [1:30] Step 1: concurrency
**TYPE:** (step-01-concurrency) the `concurrency` block.
**SAY:** "Two people push at once, and two publishes run together: they can overwrite each other. A group name makes them take turns."

## [3:00] Four safe habits
**SCREEN:** Four short lines.
**SAY:** "Pin versions. Never put a secret in a file. Pass inputs through env. Give the least permission. That is most of what you need."

## [5:30] Step 2: the checker
**TYPE:** (step-02-lint-helper) `check_workflow()`.
**SAY:** "It reads the yaml, and for each job and each step it asks a few questions. Each problem is a row in a table: the rule, the place, the message. One trap: yaml reads the word on as true, so we look for both."

## [9:00] Step 3: the script
**TYPE:** (step-03-lint-script) `scripts/07-check-workflow.R`.
**DO:** Run it; change `@v7` to `@main`; run it again.
**SAY:** "Good file: one line, exit zero. Bad file: a table, exit one. The same idea as the build script."

## [11:30] A word about data
**SAY:** "Our data are simulated, so the repository can be public. Real case data are not for a public repository. Keep them private, or fetch them with a secret. Decide that before the first push."

## [12:30] Recap
**SAY:** "Concurrency, four habits, a checker. Next: the dry run."

## Ending
**SAY:** "That is lesson 7.6. Do the exercise, and check your work with the script."
