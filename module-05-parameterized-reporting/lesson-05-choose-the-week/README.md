# Lesson 5.5: Choose the week
**Video length:** about 11 minutes · **Practice:** 20 minutes · **Quiz:** 5 questions

## In this lesson
- Add a second parameter, `week_to`, to show the report as of an earlier week
- Change the banner for each report with the `metadata` argument
- Make the list of jobs a table: one row per report, one column per parameter
- Use `pmap()` to run through the table

## Step files (`code/`)
Each step folder is the whole project at that point. Copy one into your project folder to catch up. In lessons 5.1 and 5.2 render `reports/sitrep.qmd`; from lesson 5.3 run `scripts/05-render-reports.R`.

| Folder | What it adds | Check result |
|---|---|---|
| `step-01-the-week-parameter/` | `week_to` in the YAML and a filter in the setup chunk | a report as of an earlier week |
| `step-02-the-banner/` | `metadata` with the subtitle and period | the banner says the area and the weeks |
| `step-03-a-table-of-jobs/` | `to_make <- tibble(state, week_to)` and `pmap()` | one row per report |

## The code you write
`````
# in the YAML
params:
  state: "All"
  week_to: "2026-W46"

# in the setup chunk
all_data <- filter(raw_data, epi_week <= params$week_to)

# in render_report()
quarto_render(
  input          = here("reports", "sitrep.qmd"),
  execute_params = list(state = state, week_to = week_to),
  metadata       = list(
    subtitle = paste0(if (state == "All") "All states" else state, ": simulated outbreak line list, ", first_week, " to ", week_to),
    period   = paste(first_week, "to", week_to)
  ),
  output_file = file
)

# in the script
to_make <- tibble(state = states, week_to = week_to)
results <- pmap(to_make, render_report) |> list_rbind()
`````

## The ideas
| Idea | Meaning |
|---|---|
| `week_to` | The last week to include: the report "as of" that week. Weeks are text like `2026-W44`, and text compares in the right order |
| as-of report | What the report would have said at the end of that week. You can remake last month's report |
| `metadata` | Overrides YAML values (title, subtitle, period) for one render, from R. The banner changes without editing the file |
| `pmap()` | Runs a function once per row of a table, passing each column by name |
| a table of jobs | A tibble with one row per report: easy to see, easy to filter, easy to add a column |

## What you should see
With `week_to = "2026-W44"` the national report counts 738 cases (only the cases up to that week), and the banner reads `All states: simulated outbreak line list, 2026-W35 to 2026-W44`. The file is `sitrep_2026-W44_All.pdf`.

## Common mistakes
| Problem | Fix |
|---|---|
| `week_to` has no effect | The filter is missing in the setup chunk, or the report was rendered without `execute_params` |
| The banner still says W46 | `metadata` was not passed, or the YAML key is spelt differently (`period`, `subtitle`) |
| `pmap()` says an argument is unused | A column of the table has no matching argument in `render_report()`. Column names must match argument names |
| An empty report for a week | No cases up to that week: check the week is in the data |
| Weeks compare wrongly | Weeks must be text in the form `2026-W04`, with two digits, so that they sort in order |

## Next
Lesson 5.6: reports that do not break.
