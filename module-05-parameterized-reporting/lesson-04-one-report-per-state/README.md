# Lesson 5.4: One report per state
**Video length:** about 12 minutes · **Practice:** 25 minutes · **Quiz:** 5 questions

## In this lesson
- Get the list of states from the data, and add "All"
- Render them all with `walk()` from `purrr`
- Print progress: what is being rendered, and how long it took
- Collect one row per report in a table with `map()` and `list_rbind()`

## Step files (`code/`)
Each step folder is the whole project at that point. Copy one into your project folder to catch up. In lessons 5.1 and 5.2 render `reports/sitrep.qmd`; from lesson 5.3 run `scripts/05-render-reports.R`.

| Folder | What it adds | Check result |
|---|---|---|
| `step-01-a-loop/` | `states` and `walk(states, render_report)` | 7 PDFs in `output/reports/` |
| `step-02-progress-messages/` | `cat()` lines with the time | `Rendering Borno ... done in 5.4 s` |
| `step-03-a-results-table/` | `render_report()` returns a row; `map() |> list_rbind()` | a table of 7 rows |

## The code you write
`````
library(purrr)

linelist <- read_csv(here("data", "clean", "linelist_clean.csv"), show_col_types = FALSE)
states   <- c("All", sort(unique(linelist$state)))

results <- map(states, render_report) |> list_rbind()
print(results)
`````

## The ideas
| Idea | Meaning |
|---|---|
| `unique()` and `sort()` | The list of states comes from the data: a new state in the data gets a report with no edit |
| `walk()` | Do something for each item and throw away the result: good for saving files |
| `map()` | Do something for each item and keep each result, in a list |
| `list_rbind()` | Stack a list of one-row tables into one table |
| progress messages | `cat()` shows what is happening during a minute-long job |
| the cost | Each report takes about 5 seconds: the seven take about 40 seconds. By hand: an afternoon |

## What you should see
Seven PDFs: `sitrep_2026-W46_All.pdf` and one per state. The console shows `Rendering Borno ... done in 5.4 s` for each, and at the end a table with the state, the week, the file and the seconds.

## Common mistakes
| Problem | Fix |
|---|---|
| The loop stops at the first error | That is how `walk()` works: one error stops everything. Lesson 5.6 makes each report safe |
| `could not find function "list_rbind"` | `purrr` 1.0 or later is needed: `install.packages("purrr")` |
| Only one PDF is left | The file name has no state in it, so each report overwrites the last. Check `report_name()` |
| The states are in a different order | `sort()` puts them in alphabetical order. "All" is added first on purpose |
| The loop is slow | Each report is a full render: about 5 seconds. Keep the loop for the weekly run, not for every small edit |

## Next
Lesson 5.5: choose the week.
