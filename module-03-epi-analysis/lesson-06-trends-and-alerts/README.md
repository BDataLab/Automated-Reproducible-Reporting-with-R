# Lesson 3.6: Trends and alerts
**Video length:** about 12 minutes · **Practice:** 20 minutes · **Quiz:** 5 questions

## In this lesson
- Weekly cases with a **3-week average** and the **percent change**
- Flag weeks that were **rising** two weeks in a row
- Check each state: is the **latest week** much higher than usual?
- Chart the trend with the moving average

## Step files (`code/`)
| Folder | What it adds | Check result |
|---|---|---|
| `step-01-weekly-trend/` | `weekly_trend()` | 3-week average: W37 42.7 ... peak 95.7 in W42 |
| `step-02-flag-rising/` | `flag_rising()` | `Rising weeks: 2026-W37, 2026-W38, 2026-W39, 2026-W40` |
| `step-03-state-signal/` | `latest_week_signal()` | Niger: 28 cases against an average of 13 (ratio 2.2), signal TRUE |
| `step-04-chart/` | `trend_chart()` | `Saved output/figures/weekly_trend.png` |

## The code you write
```r
weekly_trend <- function(df) {
  df |>
    count(epi_week, name = "cases") |>
    arrange(epi_week) |>
    mutate(avg_3wk    = round((cases + lag(cases) + lag(cases, 2)) / 3, 1),
           change_pct = round((cases / lag(cases) - 1) * 100, 1))
}
```
```r
flag_rising <- function(trend) {
  trend |> mutate(rising = coalesce(cases > lag(cases) & lag(cases) > lag(cases, 2), FALSE))
}
```

## The ideas
| Idea | Meaning |
|---|---|
| `lag(x)` | The previous value in the column; `lag(x, 2)` two values back |
| moving average | The average of the last few weeks: smooths the ups and downs |
| percent change | (this week / last week - 1) x 100 |
| signal | A simple rule that flags something worth a look. It is a prompt to check, not a diagnosis |
| `complete()` | Add the missing combinations (a state with no cases that week) with 0 |
| `min_cases` | Do not flag a state on a tiny count: 2 against 1 is a ratio of 2, but not a signal |

## What the signals say
The outbreak was **rising** in W37 to W40, peaked at W42 and has been falling since. But one state does not follow: **Niger** reported 28 cases in W46, against an average of 13 in the four weeks before (2.2 times). Rivers has a ratio of 2.0 too, but only 2 cases, so it is not flagged. Always ask: is the signal based on enough cases?

## Common mistakes
| Problem | Fix |
|---|---|
| The first weeks of `avg_3wk` are `NA` | Correct: there are not three weeks yet |
| `flag_rising` gives `NA` | The first rows have no previous week. `coalesce(..., FALSE)` turns them into FALSE |
| A state is missing from the signal table | It had no cases in some weeks. `complete()` adds those as 0 |
| Everything is flagged | The threshold is too low, or `min_cases` is too small. Check the numbers behind the flag |

## Next
Lesson 3.7: key messages and report tables.
