# Lesson 1.7: Clean the dates, ages and duplicates
**Video length:** about 12 minutes · **Practice:** 30 minutes · **Quiz:** 5 questions

## In this lesson
- Parse two date formats with `parse_date_time()`
- Turn ages into numbers, and impossible ages into `NA`
- Remove duplicate cases with `distinct()`
- Add a reporting week (`epi_week`) with `format()`

## Step files (`code/`)
| File | What it adds | Check result (week 2026-W40) |
|---|---|---|
| `step-01-dates.R` | dates parsed | range `2026-09-28` to `2026-10-04` |
| `step-02-age.R` | age as a number | min 5, max 88, **6 missing** |
| `step-03-duplicates.R` | one row per case | **98 rows** (from 101) |
| `step-04-epi-week.R` | `epi_week` column | `2026-W40`: 98 |

## The code you write
```r
# 3d. Dates: accept both 2026-09-29 and 29/09/2026
clean <- clean |>
  mutate(across(c(report_date, onset_date),
                ~ as_date(parse_date_time(.x, orders = c("Ymd", "dmY")))))

range(clean$report_date)

# 3e. Age: a number; impossible values become missing
clean <- clean |>
  mutate(age = suppressWarnings(as.numeric(age)),
         age = if_else(age < 0 | age > 110, NA_real_, age))

summary(clean$age)

# 3f. Duplicates: keep one row per case
clean <- clean |>
  distinct(case_id, .keep_all = TRUE)

cat("Rows after removing duplicates:", nrow(clean), "\n")

# 3g. A new column: the reporting week
clean <- clean |>
  mutate(epi_week = format(report_date, "%G-W%V"), .before = report_date)

count(clean, epi_week)
```

## The ideas
| Idea | Meaning |
|---|---|
| `parse_date_time(x, orders = c("Ymd", "dmY"))` | Try each format in order: year-month-day first, then day-month-year |
| `as_date()` | Make it a plain date (no time of day) |
| `as.numeric()` | Turn text into a number (text that is not a number becomes `NA`) |
| `if_else(test, yes, no)` | One if/then rule |
| `NA_real_` | A missing **number** |
| `distinct(case_id, .keep_all = TRUE)` | Keep the first row for each `case_id`, and keep all the columns |
| `format(date, "%G-W%V")` | The ISO year and week, like `2026-W40` |
| `.before = report_date` | Put the new column just before `report_date` |

## The date ambiguity (important)
`01/09/2026` could be 1 September or 9 January. Here we **agreed** that slash dates are day-first. In real work, **ask the data owner** and write the answer down. Never assume.

## Why `report_date` for the week?
We count a case in the week it was **reported**, because that is when a manager receives it. Later in the course you will also look at the week of **onset**, and see why they differ.

## Common mistakes
| Problem | Fix |
|---|---|
| Dates all `NA` | The order of formats is wrong, or the text has extra spaces (we already ran `str_squish()`) |
| `could not find function "parse_date_time"` | Run `library(lubridate)` |
| Rows did not drop to 98 | Check `distinct(case_id, .keep_all = TRUE)`: without `.keep_all` you lose all the other columns |
| Ages still contain 999 | The `if_else()` rule must say `age < 0 | age > 110` |

## Next
Lesson 1.8: check and save.
