# Lesson 7.3: Every Monday, and any week: RECORDING SCRIPT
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
**SCREEN:** A Monday morning, 06:00, the building empty.
**SAY:** "The workflow can run by itself. All we need is a clock. And a way to ask for another week, for the day the director says: show me week forty-four."

## [1:30] Step 1: cron
**TYPE:** (step-01-schedule) `schedule` and the cron line.
**SAY:** "Five fields. Minute zero, hour six, any day, any month, day one: Monday. It is UTC. In Abuja that is seven in the morning."

## [3:30] Step 2: choose the week
**TYPE:** (step-02-choose-the-week) `inputs`, `env: WEEK`, `$WEEK`.
**DO:** Push; press Run workflow; type `2026-W44`.
**SAY:** "The button now asks for a week. And look where the week goes: into env, not into the command."

## [6:30] Why not inside run
**SCREEN:** The line `run: Rscript ... ${{ inputs.week }}` in red.
**SAY:** "GitHub pastes inputs into the text of the command before it runs. If someone types a semicolon and a command, the command runs. Through env, it is only data. A small habit that avoids a big problem."

## [8:00] Step 3: new data
**TYPE:** (step-03-new-data) `paths:`.
**SAY:** "Push a new weekly file: the site rebuilds. Change a script: it rebuilds. Change the README: nothing."

## [10:00] Gotchas
**SAY:** "Two things to know. Scheduled runs can be late. And in a public repository GitHub switches them off after sixty days without activity. Push something, and they wake up."

## [11:30] Recap
**SAY:** "A clock, an input, a safe way to use it. Next: what to do when it fails."

## Ending
**SAY:** "That is lesson 7.3. Do the exercise, and check your work with the script."
