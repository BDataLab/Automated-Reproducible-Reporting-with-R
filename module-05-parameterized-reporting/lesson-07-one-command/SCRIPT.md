# Lesson 5.7: One command: RECORDING SCRIPT
**Target length:** 11 minutes of finished video (about 550 words of narration, plus live typing, rendering and pauses) · **Files used:** `code/` step folders

## Before you record
- [ ] Open the project; load the files from the previous lesson's `code/end/` (or `start/` for this lesson); restart R
- [ ] Quarto 1.4 or later; R packages `quarto`, `purrr`, `readr`, `tibble`, `here` installed; one test render succeeded
- [ ] Expected facts: 847 cases, 12 weeks (W35 to W46); Borno 276 (32.6%), 6 deaths, CFR 2.2%; top LGA Maiduguri 117
- [ ] The PDF viewer open beside the editor, and a Terminal tab open in the project folder
- [ ] One report takes 5 to 6 seconds, seven take about 40 seconds: speak over the wait, do not cut away

---

## [0:00] Hook
**SCREEN:** The RStudio window closing; a Terminal with one line.
**SAY:** "The best automation is one command. No RStudio, no clicking, no remembering."

## [1:30] Step 1: the week argument
**TYPE:** (step-01-the-week-argument) `commandArgs` and the usage comment.
**DO:** In the Terminal: `Rscript scripts/05-render-reports.R 2026-W44`.
**SAY:** "Anything you type after the file name arrives in args. No argument: the last week in the data. With an argument: that week. Seven reports, as of week forty-four."

## [4:30] Step 2: a summary line
**TYPE:** (step-02-a-summary-line).
**SAY:** "One line at the end: how many, which week, how long, how many ok, how many failed. The first thing you read on Monday."

## [6:30] A planned mistake
**DO:** Run with `2026-W99`; show `0 ok, 7 failed`; then `echo $?` (or `$LASTEXITCODE` in PowerShell).
**SAY:** "A week that does not exist: seven failures, as they should be. But look at the exit status: zero. The computer thinks everything is fine."

## [8:00] Step 3: the exit status
**TYPE:** (step-03-exit-status) `quit(status = 1)`.
**DO:** Run again; show the status 1.
**SAY:** "Zero means success. Anything else means failure. Now, whoever starts this script, a schedule, a server, GitHub Actions, can tell if it worked."

## [10:00] Recap
**SAY:** "One command, a week argument, a summary line, an honest exit status. Next: the project."

## Ending
**SAY:** "That is lesson 5.7. Do the exercise, and check your work with the script."
