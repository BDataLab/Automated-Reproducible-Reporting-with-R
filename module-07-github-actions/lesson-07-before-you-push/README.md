# Lesson 7.7: Before you push
**Video length:** about 11 minutes · **Practice:** 20 minutes · **Quiz:** 5 questions

## In this lesson
- Run on your own computer what GitHub will run
- Check the workflow, build the site and read the summary in one command
- Stop at the first problem
- Know what a local run cannot tell you

## Step files (`code/`)
Each step folder holds the files of your project at that point (`.github/workflows/`, `R/`, `scripts/`). Copy one into your project folder to catch up. Before lesson 7.1, your project needs the files from Modules 3, 5 and 6 (the Module 6 end files: `module-06-dashboards-and-deployment/lesson-07-keep-it-up-to-date/code/end/`). The `.github` folder starts with a dot: it may be hidden in your file explorer.

| Folder | What it adds | Check result |
|---|---|---|
| `step-01-lint-first/` | `scripts/07-preflight.R`: step 1, the checker | a bad workflow stops the script |
| `step-02-run-the-build/` | step 2: the build, with the week | the site is built |
| `step-03-the-summary/` | step 3: the summary GitHub would show | `All good: you can push` |

## The code you write
`````
# scripts/07-preflight.R
args <- commandArgs(trailingOnly = TRUE)
week <- if (length(args) >= 1) args[1] else character()

cat("1/3  Checking the workflow file\n")
res <- system2("Rscript", shQuote(here("scripts", "07-check-workflow.R")))
if (res != 0) stop("fix the workflow file first", call. = FALSE)

cat("2/3  Running the build, as the workflow does\n")
res <- system2("Rscript", c(shQuote(here("scripts", "06-build-site.R")), week))
if (res != 0) stop("the build failed: GitHub would show a red cross", call. = FALSE)

cat("3/3  The summary GitHub would show\n")
summary_file <- tempfile(fileext = ".md")
system2("Rscript", shQuote(here("scripts", "07-step-summary.R")), stdout = summary_file)
cat(readLines(summary_file), sep = "\n")
cat("\nAll good: you can push\n")
`````

## The ideas
| Idea | Meaning |
|---|---|
| a dry run | Doing the work once on your own computer first. A failure costs seconds, not a push and a wait |
| same commands | The preflight runs the same scripts the workflow runs: the checker, the build, the summary |
| stop at the first problem | `stop()` ends the script with an error. Fix one thing at a time |
| what it cannot tell you | It cannot test GitHub itself: the permissions, the Pages setting, the cache, Ubuntu fonts. Those show only on GitHub |
| a good habit | Run the preflight, then push, then watch the first run |
| reading a failed run | Open the run, click the red step, read the last lines of its log. The real error is almost always there |

## What you should see
`Rscript scripts/07-preflight.R 2026-W44` prints `1/3`, `2/3`, `3/3`, the summary (`7 reports for 2026-W44: 7 ok, 0 failed.` and a table) and `All good: you can push`. If the workflow file has a problem, it stops after step 1 and says `fix the workflow file first`.

## Common mistakes
| Problem | Fix |
|---|---|
| It stops at `fix the workflow file first` | Run `Rscript scripts/07-check-workflow.R` alone and read the table |
| It passes locally but fails on GitHub | A difference between your computer and the clean machine: a package missing from `packages:`, a file not committed, a path with a capital letter (Linux cares), or a Pages setting |
| `cannot open file` for a data file on GitHub only | The file is on your computer but not committed. Run `git status` |
| Capital letters in file names | Windows ignores them, Linux does not: `Data.csv` and `data.csv` are two files on GitHub |
| The preflight is slow | It builds the whole site: about a minute. Use it before a push, not after every edit |

## Next
Lesson 7.8: the module project, tell me when the build fails.
