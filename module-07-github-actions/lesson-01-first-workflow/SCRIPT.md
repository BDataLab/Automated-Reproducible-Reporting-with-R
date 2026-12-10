# Lesson 7.1: Your first workflow: RECORDING SCRIPT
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
**SCREEN:** A calendar and a sleeping person.
**SAY:** "Every Monday you run one command. It takes a minute. But you must remember, you must have your laptop, and your laptop must have everything installed. A computer in the cloud has none of these problems, and GitHub lends you one for free."

## [1:30] What a workflow is
**SCREEN:** The folder `.github/workflows/` in the project.
**SAY:** "A workflow is one file. It says: when this happens, start a clean computer and do these steps. The folder name is fixed: dot github, workflows."

## [3:00] Step 1: hello
**TYPE:** (step-01-hello) the file with `name`, `on: workflow_dispatch`, one job and a step with `echo`.
**DO:** Commit, push, open the Actions tab, press Run workflow.
**SAY:** "On: the trigger, here a button. Jobs, build. Runs on ubuntu latest. Steps: one, with a run: a command. Green tick, and our line in the log."

## [6:00] A planned mistake
**DO:** Indent a line with a tab; push; show `Invalid workflow file`.
**SAY:** "Yaml uses spaces. Two for each level. A tab breaks it. In lesson 7.6 a script will check the file before you push."

## [7:00] Step 2: checkout
**TYPE:** (step-02-checkout) `actions/checkout@v7`, then `ls -la`.
**SAY:** "The machine is empty. Checkout copies your repository onto it. Uses is a ready-made step; run is a command we write."

## [9:00] Step 3: on push
**TYPE:** (step-03-run-on-push) `push` with `branches: [main]`.
**SAY:** "Now every push to main starts it. Keep the button too: it is how you run it by hand."

## [10:30] Recap
**SAY:** "A workflow: triggers, a job, steps. Next: put R and Quarto on that machine, and build our site."

## Ending
**SAY:** "That is lesson 7.1. Do the exercise, and check your work with the script."
