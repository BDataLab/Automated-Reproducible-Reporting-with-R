# Lesson 6.7: Keep it up to date
**Video length:** about 12 minutes · **Practice:** 20 minutes · **Quiz:** 5 questions

## In this lesson
- Write one script that builds the reports, the site and the checks
- Pass the week as an argument
- Print a summary line
- Stop with an exit status when a link is broken

## Step files (`code/`)
Each step folder holds the files of your project at that point (`site/`, `R/`, `scripts/`). Copy one into your project folder to catch up. Before lesson 6.1, copy the Module 5 end files into your project (`module-05-parameterized-reporting/lesson-07-one-command/code/end/`), and `R/epi_functions.R` from Module 3.

| Folder | What it adds | Check result |
|---|---|---|
| `step-01-one-script/` | `scripts/06-build-site.R`: copy the PDFs, render the site, write `.nojekyll` | a built site for one command |
| `step-02-the-reports-too/` | the script also makes the 7 reports (it runs the Module 5 script) | no need to run the reports first |
| `step-03-check-and-exit/` | `check_links()`, a summary with the broken links, `quit(status = 1)` | `Site for 2026-W46 built in 51 s: 7 reports, 0 broken links` |

## The code you write
`````
# scripts/06-build-site.R
library(here); library(readr); library(quarto)
source(here("R", "site_helpers.R"))

linelist <- read_csv(here("data", "clean", "linelist_clean.csv"), show_col_types = FALSE)
args     <- commandArgs(trailingOnly = TRUE)
week_to  <- if (length(args) >= 1) args[1] else max(linelist$epi_week)
started  <- Sys.time()

cat("Making the reports for", week_to, "\n")
res <- system2("Rscript", c(shQuote(here("scripts", "05-render-reports.R")), week_to))
if (res != 0) cat("Some reports failed: they are left out of the list\n")

cat("Copying the PDFs into the site\n")
n_pdf <- copy_reports()

cat("Building the website\n")
quarto_render(here("site"), execute_params = list(week_to = week_to), quiet = TRUE)
write_nojekyll()

cat("Checking the links\n")
broken <- check_links()
if (nrow(broken) > 0) print(broken)

secs <- as.numeric(difftime(Sys.time(), started, units = "secs"))
cat(sprintf("\nSite for %s built in %.0f s: %d reports, %d broken links\n", week_to, secs, n_pdf, nrow(broken)))
if (nrow(broken) > 0) quit(status = 1)
`````

## The ideas
| Idea | Meaning |
|---|---|
| one command | `Rscript scripts/06-build-site.R 2026-W44` does everything: the reports, the PDFs, the dashboard, the checks |
| order matters | The reports come first, then the copy, then the site, then the check. Each step needs the one before |
| `system2("Rscript", ...)` | Runs another R script as a command, and gives back its exit status |
| `quarto_render("site", execute_params = ...)` | Builds the whole site and passes `week_to` to the dashboard |
| summary line | One sentence that says what happened. You read it in a second, and a computer can search for it |
| exit status | 0 = fine, 1 = something is wrong. Lesson 7 uses it to send you an alert |
| every Monday | A new week of data: add the file, run the command, publish `docs/` |

## What you should see
The console shows the five steps and ends with `Site for 2026-W46 built in 51 s: 7 reports, 0 broken links`. `docs/` has the dashboard, the reports page, seven PDFs and `.nojekyll`. With `2026-W44` the dashboard says 738 cases and the PDFs are named `sitrep_2026-W44_...`.

## Common mistakes
| Problem | Fix |
|---|---|
| The reports page lists reports of last week | The manifest was not rebuilt. Use the whole script: it makes the reports first |
| `cannot open file '../output/reports/manifest.csv'` | The reports step failed before writing the manifest. Run `scripts/05-render-reports.R` by hand to see why |
| The script stops in the middle | Run it from the project folder, and check that the `quarto` R package is installed |
| The exit status is always 0 | `quit(status = 1)` is missing, or `broken` is empty because the check ran before the site was built |
| The site shows the wrong week | `execute_params = list(week_to = week_to)` is missing from `quarto_render()` |

## Next
Lesson 6.8: the module project, a Signals page.
