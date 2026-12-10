# Lesson 5.7: One command
**Video length:** about 11 minutes · **Practice:** 20 minutes · **Quiz:** 5 questions

## In this lesson
- Take the week from the command line with `commandArgs()`
- Print a one-line summary of the run
- Give the script an exit status: 0 when everything worked, 1 when something failed
- Run the whole thing with `Rscript scripts/05-render-reports.R`

## Step files (`code/`)
Each step folder is the whole project at that point. Copy one into your project folder to catch up. In lessons 5.1 and 5.2 render `reports/sitrep.qmd`; from lesson 5.3 run `scripts/05-render-reports.R`.

| Folder | What it adds | Check result |
|---|---|---|
| `step-01-the-week-argument/` | `commandArgs(trailingOnly = TRUE)` and the usage comment | `Rscript scripts/05-render-reports.R 2026-W44` |
| `step-02-a-summary-line/` | `started`, counts, and one `cat()` | `Rendered 7 reports for 2026-W46 in 40 s: 7 ok, 0 failed` |
| `step-03-exit-status/` | `quit(status = 1)` when something failed | a script that tells the computer if it worked |

## The code you write
`````
args    <- commandArgs(trailingOnly = TRUE)          # what you type after the file name
week_to <- if (length(args) >= 1) args[1] else max(linelist$epi_week)

# ... render everything, collect `results` ...

cat(sprintf("\nRendered %d reports for %s in %.0f s: %d ok, %d failed\n",
            nrow(results), week_to, secs, n_ok, n_bad))

# 0 = fine, 1 = something failed
if (n_bad > 0) quit(status = 1)
`````

## The ideas
| Idea | Meaning |
|---|---|
| `Rscript` | Runs an R file from the Terminal, with no RStudio |
| `commandArgs(trailingOnly = TRUE)` | What you typed after the file name, as a vector of text |
| default | No argument: the last week in the data |
| exit status | A number the script gives back when it ends: 0 = success, anything else = failure |
| `quit(status = 1)` | Ends the script and reports a failure to whoever started it |
| why it matters | A scheduled job, or GitHub Actions in Module 7, reads the exit status to know whether to send an alert |

## What you should see
`Rscript scripts/05-render-reports.R` makes the 7 reports for the last week in the data and prints `Rendered 7 reports for 2026-W46 in 40 s: 7 ok, 0 failed`. With `2026-W44` it makes the reports as of that week. With a week that does not exist, it prints `0 ok, 7 failed` and ends with status 1.

## Common mistakes
| Problem | Fix |
|---|---|
| `commandArgs()` is empty in RStudio | Arguments only exist when you run the file with `Rscript` in the Terminal. In RStudio the default is used |
| `Rscript` is not recognised | R's `bin` folder is not on the PATH. Use the full path, or run it from the RStudio Terminal |
| The script says all ok but a PDF is missing | Check the manifest: `ok` means the render finished. Open the file to be sure |
| The exit status is always 0 | `quit(status = 1)` must come after the counts, and only when `n_bad > 0` |
| The week argument is wrong | Weeks are written `2026-W44`, with a capital W. Lesson 5.6's check stops the report with a clear message |

## Next
Lesson 5.8: the module project.
