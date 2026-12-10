# Lesson 7.5: Publish with GitHub Pages: RECORDING SCRIPT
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
**SCREEN:** A site that works on your computer.
**SAY:** "In module six you put the docs folder on the web by hand. Today the workflow does it, and you never touch it again."

## [1:30] Settings first
**SCREEN:** The repository, Settings, Pages.
**SAY:** "One setting, once: the source for Pages is GitHub Actions. Not a branch."
**SAY:** "Remember: it is a public page. Our data are simulated. Real case data must never go here."

## [3:00] Step 1: permissions
**TYPE:** (step-01-permissions) the `permissions:` block.
**SAY:** "Runs have very few rights by default. We give three: read the code, write to Pages, and an identity token that proves this run belongs to this repository. Only what is needed."

## [5:00] Step 2: upload
**TYPE:** (step-02-upload-pages) `upload-pages-artifact` with `path: docs`.
**SAY:** "The last step of the build job: pack the docs folder."

## [6:30] Step 3: deploy
**TYPE:** (step-03-deploy-job) the second job.
**DO:** Push; watch the two jobs; open the address.
**SAY:** "A second job. Needs build: it waits, and it does not start if the build failed. So a broken build never replaces the good site."

## [9:30] A planned mistake
**DO:** Remove `pages: write`; push; show `Resource not accessible by integration`.
**SAY:** "Not enough rights. The message names the problem; the fix is the permission."

## [11:00] Recap
**SAY:** "Permissions, upload, deploy. Next: safe and tidy."

## Ending
**SAY:** "That is lesson 7.5. Do the exercise, and check your work with the script."
