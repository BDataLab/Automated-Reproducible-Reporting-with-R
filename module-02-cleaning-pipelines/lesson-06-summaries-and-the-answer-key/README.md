# Lesson 2.6: Summaries and the answer key
**Video length:** about 9 minutes · **Practice:** 20 minutes · **Quiz:** 5 questions

## In this lesson
- Summarise cases and deaths by week and state
- Compare the summary with the official `weekly_summary.csv` (63 rows)
- Save the cleaned line list and the summary to `output/`

## Step files (`code/`)
| Folder | What it adds | Check result |
|---|---|---|
| `step-01-weekly-summary/` | `weekly_summary` with `cases` and `deaths` | rows for W40 |
| `step-02-compare-summary/` | compares with the key, restricted to its weeks | `The weekly summary matches the answer key (63 rows)` |
| `step-03-save-everything/` | writes `output/linelist_clean.csv` and `output/weekly_summary.csv` | `Pipeline done: 847 clean cases in 12 weeks saved to output/` |

## The code you write
```r
weekly_summary <- linelist |>
  group_by(epi_week, state) |>
  summarise(cases = n(), deaths = sum(outcome == "Died", na.rm = TRUE), .groups = "drop")

key_summary <- read_csv(here("data", "clean", "weekly_summary.csv"), show_col_types = FALSE)
ours <- weekly_summary |> filter(epi_week %in% unique(key_summary$epi_week))
stopifnot("weekly summary matches the answer key" =
            isTRUE(all.equal(as.data.frame(ours), as.data.frame(key_summary), check.attributes = FALSE)))
```

## The ideas
| Idea | Meaning |
|---|---|
| `group_by()` + `summarise()` | One row per group, with counts or totals |
| `n()` | Number of rows in the group |
| `sum(outcome == "Died", na.rm = TRUE)` | Count the deaths, ignoring missing outcomes |
| `.groups = "drop"` | Return an ordinary table when done |
| `all.equal()` | Are two tables the same (apart from tiny rounding)? |
| `stopifnot("message" = condition)` | Stop with your message if the condition is FALSE |

## Why compare with a key?
The key was made independently. If our summary matches it, we know the whole chain (reading, cleaning, checking, summarising) works. Later you will not have a key, so you will write checks instead (lesson 2.5).

## Common mistakes
| Problem | Fix |
|---|---|
| Comparison fails by a few rows | You compared **all** weeks. The key covers only W35 to W46: filter first |
| Death counts are `NA` | You forgot `na.rm = TRUE` |
| `all.equal()` complains about attributes | Convert with `as.data.frame()` and set `check.attributes = FALSE` |
| Output folder missing | `dir.create(here("output"), showWarnings = FALSE)` |

## Next
Lesson 2.7: what happens when week 47 arrives and the data surprise you.
