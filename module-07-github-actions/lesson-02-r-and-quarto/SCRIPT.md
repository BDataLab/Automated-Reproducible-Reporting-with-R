# Lesson 7.2: R and Quarto on the machine: RECORDING SCRIPT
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
**SCREEN:** The green hello run from last lesson.
**SAY:** "The machine says hello, but it cannot build anything yet: it has no R and no Quarto. We tell it, step by step, like setting up a new laptop."

## [1:30] Step 1: R
**TYPE:** (step-01-setup-r) `r-lib/actions/setup-r@v2` with `use-public-rspm`.
**SAY:** "R, from the people who make R packages. The option makes packages arrive ready-made, which saves minutes."

## [3:30] Step 2: Quarto
**TYPE:** (step-02-setup-quarto) `quarto-dev/quarto-actions/setup@v2`.
**SAY:** "Quarto, and with it Typst. That is why we chose Typst: no LaTeX to install."

## [5:00] Step 3: packages
**TYPE:** (step-03-packages) `setup-r-dependencies` and the list.
**SAY:** "A list of packages, one per line, any colon colon. The first run installs them; GitHub keeps a copy for the next run."

## [7:30] A planned mistake
**DO:** Remove `any::stringr` from the list; push; the run fails with `there is no package called stringr`.
**SAY:** "The log tells you. Our laptop had stringr; the clean machine did not. Everything the project uses must be on the list."

## [9:30] Step 4: build
**TYPE:** (step-04-build) delete the hello step; add `run: Rscript scripts/06-build-site.R`.
**DO:** Push; open the log.
**SAY:** "The same command we ran in module six. Same output, on a machine in the cloud."

## [12:00] Recap
**SAY:** "Checkout, R, Quarto, packages, build. Next: make it run by itself."

## Ending
**SAY:** "That is lesson 7.2. Do the exercise, and check your work with the script."
