# Lesson 2.7: When the data surprise you
**Video length:** about 12 minutes · **Practice:** 25 minutes · **Quiz:** 5 questions

## In this lesson
- Week 47 arrives, and it is **not** like the first 12 weeks
- Your guard **stops** the pipeline, exactly as designed, twice
- Fix one problem in the **cleaning code** (the spelling `Niger-State`)
- Handle the other problem by **setting rows aside** (quarantine) and logging them
- Decide: when do you stop, and when do you set rows aside?

## Before you start
Copy `lesson-07-when-the-data-surprises-you/data/linelist_2026-W47.csv` into your project's `data/raw/` folder. You now have 13 files.

## Step files (`code/`)
| Folder | What it adds | Check result |
|---|---|---|
| `start/` | the pipeline from lesson 2.6 | **stops**: `unknown state: Niger-` |
| `step-01-fix-state-spelling/` | the state pattern becomes `"(?i)[ -]*state$"` | **stops again**: `onset date is after the report date in 2 row(s)` |
| `step-02-quarantine-bad-rows/` | `split_bad_rows()` sets those rows aside and saves them | `2 row(s) rejected: see output/rejected_rows.csv`, then `898 clean cases in 13 weeks` |

## What is in week 47?
| Surprise | What it looks like | What we do |
|---|---|---|
| `Niger-State` (3 rows) | the cleaning code only removed `Niger State`, so we got `Niger-` | **Fix the code**: the pattern now allows a space or a dash before `State` |
| Onset **after** report (2 rows: CH-00851, CH-00856) | a case cannot be reported before it starts | **Set aside**, save in `output/rejected_rows.csv`, keep going |
| 1 duplicate row | the same case appears twice | already handled by `distinct()` |

## The code you write
```r
# in clean_linelist(): the state step now also handles "Niger-State"
mutate(state = str_to_title(str_remove(state, "(?i)[ -]*state$")))

# a new helper
split_bad_rows <- function(df) {
  bad <- !is.na(df$onset_date) & !is.na(df$report_date) & df$onset_date > df$report_date
  list(good = df[!bad, ], bad = df[bad, ])
}
```
```r
split <- split_bad_rows(linelist)
linelist <- split$good
if (nrow(split$bad) > 0) {
  write_csv(split$bad, here("output", "rejected_rows.csv"))
  cat(nrow(split$bad), "row(s) rejected: see output/rejected_rows.csv\n")
}
linelist <- validate_linelist(linelist)
```

## The ideas
| Idea | Meaning |
|---|---|
| quarantine | Put suspicious rows in a separate file instead of losing them |
| stop vs set aside | **Stop** when the problem might be everywhere or the cause is unknown. **Set aside** when a few rows are clearly impossible and the rest are fine |
| a list with `good` and `bad` | A function can return two tables at once |
| `(?i)[ -]*state$` | Ignore capitals; allow any number of spaces or dashes; the word `state` at the end |
| log everything | Nothing is silently dropped: rejected rows are written to a file |

## Why this lesson matters
Real data will surprise you. The first goal is that the pipeline **notices**. The second is that you **decide on purpose** what to do, and leave a record.

## Common mistakes
| Problem | Fix |
|---|---|
| The pipeline does not stop at the start of the lesson | W47 is not in `data/raw/`. Copy it there |
| You "fix" it by deleting the guard | Never: fix the cause, or set aside the rows, and keep the guard |
| Rows disappear without a trace | Always write the rejected rows to a file |
| The final count is not 898 | 847 + 54 raw rows of W47 − 1 duplicate − 2 rejected = 898. Check that the W47 file has 54 rows and that `data/raw/` holds exactly 13 files |

## Next
Lesson 2.8: the module project.
