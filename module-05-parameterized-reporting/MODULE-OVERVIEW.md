# Module 5: Parameterized reporting

**Time:** about 8 to 10 hours · **Lessons:** 8 (7 with video, 1 project) · **You finish with:** one report file that can be about any state and any week, and one command that makes all the reports and a list of what was made.

## The question this module answers
"How do I make the same report for every state, every week, without copying anything?" You turn the report into a function: its inputs are **parameters**, its output is a PDF. Then R calls it in a loop.

## What you build
- `reports/sitrep.qmd` with two parameters, `state` and `week_to`: the report for the whole country, or for one state, as of any week
- `R/render_helpers.R` with `render_report()`: renders one report, never stops the loop, returns one row
- `scripts/05-render-reports.R`: one command, `Rscript scripts/05-render-reports.R 2026-W46`, makes 7 PDFs in `output/reports/`, a `manifest.csv`, a summary line and an exit status

## Lessons
| # | Lesson | Practice | You learn |
|---|---|---|---|
| 5.1 | Your first parameter | 20 min | `params:`, `params$state`, `-P state:Borno` |
| 5.2 | A report that adapts | 25 min | `is_all`, `eval: !expr`, tables with ids, sentences that stay true |
| 5.3 | Render from R | 20 min | `quarto_render()`, `execute_params`, `output_file`, a function |
| 5.4 | One report per state | 25 min | `walk()`, `map()`, `list_rbind()`, progress messages |
| 5.5 | Choose the week | 20 min | `week_to`, `metadata`, `pmap()`, a table of jobs |
| 5.6 | Reports that do not break | 20 min | `stop()`, `tryCatch()`, `manifest.csv` |
| 5.7 | One command | 20 min | `commandArgs()`, `Rscript`, a summary line, exit status |
| 5.8 | Module project | 60 to 90 min | a third parameter, `top_n`, passed all the way through |

## What you need
- Everything from Module 4: Quarto 1.4 or later, `reports/sitrep.qmd`, the Typst template files, `R/report_helpers.R`, `reports/logo.png`, and `R/epi_functions.R` from Module 3
- The R package **`quarto`**: `install.packages("quarto")`, once. Also `purrr` (1.0 or later), `readr`, `tibble`, `here`
- If you skipped Module 4: copy the files from `module-04-quarto-reports-and-typst/lesson-07-put-the-report-together/code/end/` into your project, and `assets/logo.png` into `reports/`

## How each lesson works
1. Watch the video and follow along. The `code/` folder has a snapshot after every step: copy one if you get lost.
2. Do the exercise (`exercise/EXERCISE.md`). Copy `starter.qmd` (or `starter.R`) and `check.R` as the exercise says, and run the check.
3. Take the 5-question quiz.

## Files in this module
| File | Use |
|---|---|
| `GLOSSARY.md` | Every new word, in plain language |
| `CHEATSHEET.md` | One page of syntax to keep open |
| `TROUBLESHOOTING.md` | Errors you will meet, and the fix |
| `lesson-0X-*/code/` | `start/`, step folders and `end/` for each lesson |

## Honest limits
- The seven reports are made one after another, about 5 seconds each. For many more reports you would run them in parallel: this course does not.
- A state report keeps the same five-page layout as the national report: some pages are short. Making the page breaks depend on the parameter is a stretch idea.
- Quarto turns a table chunk without output into an error when the chunk has a `tbl-` label. Lesson 5.2 shows the way round it (a pipe table with an id). Newer Quarto versions may not need it.
- The data are **simulated**. Do not use these numbers as real surveillance data.

## Next
Module 6: dashboards and deployment.
