# Lesson 2.4: The data-quality log
**Video length:** about 11 minutes · **Practice:** 20 minutes · **Quiz:** 5 questions

## In this lesson
- Why "I fixed it" is not enough: a team needs a **record** of what was wrong
- Write `quality_log(raw)`: one row of counts for each raw file
- Run it on all weeks with `map()` and `list_rbind()`
- Save the log to `output/data_quality_log.csv` and rank the files by problems

## Step files (`code/`)
| Folder | What it adds | Check result |
|---|---|---|
| `step-01-quality-function/` | `valid_states` and `quality_log()` | one row per file |
| `step-02-log-all-weeks/` | `dq_log <- list_rbind(map(raw_weeks, quality_log))` | a 12-row table |
| `step-03-save-and-rank/` | saves the CSV; ranks files | worst: W40 (73), W42 (72), W39 (58) |

## The code you write
```r
quality_log <- function(raw) {
  age_number <- suppressWarnings(as.numeric(raw$age))
  tibble(
    source_file       = first(raw$source_file),
    rows_raw          = nrow(raw),
    duplicate_cases   = nrow(raw) - n_distinct(raw$case_id),
    state_names_fixed = sum(!is.na(raw$state) & !raw$state %in% valid_states),
    sex_recoded       = sum(!is.na(raw$sex) & !raw$sex %in% c("Female", "Male")),
    dates_day_first   = sum(str_detect(raw$onset_date, "/") | str_detect(raw$report_date, "/"), na.rm = TRUE),
    age_missing       = sum(is.na(age_number)),
    age_impossible    = sum(!is.na(age_number) & (age_number < 0 | age_number > 110)),
    outcome_blank     = sum(is.na(raw$outcome) | raw$outcome == ""),
    status_blank      = sum(is.na(raw$status) | raw$status == "")
  )
}
```

## The ideas
| Idea | Meaning |
|---|---|
| data-quality log | A table of how many problems of each kind were found in each file |
| `tibble()` | Build a small table from named columns |
| `sum(condition)` | Counts the TRUE values |
| `n_distinct()` | Number of different values |
| `rowSums(pick(...))` | Add across columns, row by row |
| the log reads the **raw** data | It counts problems **before** they are fixed |

## Why a log?
A manager asks: "Is the data getting better or worse? Which district sends the messiest files?" Without a log you cannot answer. With it, you can show the trend and ask the right people to fix the problem at the source.

## Common mistakes
| Problem | Fix |
|---|---|
| Counts are all zero | You passed the **cleaned** table. The log must read the raw table |
| `object 'valid_states' not found` | Source `clean_linelist.R` again |
| Warning "NAs introduced by coercion" | We wrapped `as.numeric()` in `suppressWarnings()` because we expect that |
| The CSV is not written | `output/` does not exist: `dir.create(here("output"), showWarnings = FALSE)` |

## Next
Lesson 2.5: checks that stop the whole pipeline.
