# Module 7: Automation with GitHub Actions

**Time:** about 8 to 10 hours · **Lessons:** 8 (7 with video, 1 project) · **You finish with:** a workflow that, every Monday and on demand, builds the reports and the site on a GitHub machine, tells you how it went, publishes the site, and opens an issue if it fails.

## The question this module answers
"How do I make the Monday build run without me?" In Module 6 one command built the site. Here a computer that GitHub lends you runs that command: on a schedule, when you push, or when you press a button. You give it a file of instructions: a **workflow**.

## What you build
- `.github/workflows/build-site.yml`: triggers (a Monday schedule, a push, a button with a `week` input), a `build` job (checkout, R, Quarto, packages, the build script, a summary, kept logs, the upload of `docs/`), and a `deploy` job for GitHub Pages
- `R/workflow_helpers.R` with `check_workflow()`, and `scripts/07-check-workflow.R`: a checker that reads the workflow and lists problems before you push
- `scripts/07-step-summary.R`: the summary shown on the page of a run
- `scripts/07-preflight.R`: runs the checker, the build and the summary on your own computer
- A failure notice: a step that opens an issue when the build fails (lesson 7.8)

## Lessons
| # | Lesson | Practice | You learn |
|---|---|---|---|
| 7.1 | Your first workflow | 20 min | `.github/workflows/`, `on:`, jobs, steps, `actions/checkout` |
| 7.2 | R and Quarto on the machine | 25 min | `setup-r`, `quarto-actions/setup`, `setup-r-dependencies`, the cache |
| 7.3 | Every Monday, and any week | 25 min | `cron`, `inputs:`, `env:`, `paths:` |
| 7.4 | When it fails | 20 min | exit status, `timeout-minutes`, `if: always()`, `$GITHUB_STEP_SUMMARY`, artifacts |
| 7.5 | Publish with GitHub Pages | 25 min | `permissions:`, two jobs, `needs:`, `deploy-pages` |
| 7.6 | Safe and tidy | 25 min | `concurrency`, pinned versions, secrets, a workflow checker |
| 7.7 | Before you push | 20 min | a dry run on your own computer |
| 7.8 | Module project | 60 to 90 min | an issue when the build fails |

## What you need
- Everything from Module 6: the end files of lesson 6.7 (`site/`, `R/site_helpers.R`, `scripts/06-build-site.R`), with the Module 5 and Module 3 files they need
- The R packages `yaml` (for the checker), `quarto`, `readr`, `tibble`, `here`
- A **GitHub account** (free) and a **test repository**. A public repository gets Actions and Pages for free; a private one has a monthly allowance
- `git` installed, and your project pushed to the test repository

## How each lesson works
1. Watch the video and follow along. The `code/` folder has a snapshot after every step: copy one if you get lost.
2. Do the exercise (`exercise/EXERCISE.md`). Copy `starter.yml` (or `starter.R`) and `check.R` as the exercise says, and run the check. The checks read your workflow file: **they do not send anything to GitHub**.
3. Take the 5-question quiz.

## Files in this module
| File | Use |
|---|---|
| `GLOSSARY.md` | Every new word, in plain language |
| `CHEATSHEET.md` | One page of syntax to keep open |
| `TROUBLESHOOTING.md` | Errors you will meet, and the fix |
| `lesson-0X-*/code/` | `start/`, step folders and `end/` for each lesson |

## Honest limits
- **Nothing here was run on GitHub.** The tests check that every workflow file is valid YAML with the right shape, that the checker finds the planted problems, and that the commands of the build job really run, in order, on a computer. They cannot prove that a run succeeds on GitHub: permissions, the Pages setting, the cache and the Ubuntu machine only show there. Always watch the first run on your test repository.
- The versions of the actions in the files (`actions/checkout@v7`, `r-lib/actions/setup-r@v2`, `actions/deploy-pages@v5`, and others) were the latest when this module was written. Actions are updated often: check each one's page on GitHub and update the version if a newer major one exists.
- GitHub's pages and menus change. If a screen is different from the lesson, follow GitHub's own documentation.
- A scheduled run can start late, and GitHub switches off scheduled runs in a public repository after 60 days without activity.
- Free minutes are limited for private repositories. Check your allowance.
- The data are **simulated**, and a GitHub Pages site is public. Never publish real case data this way. Decide before the first push where real data will live.

## Next
Module 8: the capstone. You bring everything together in one project.
