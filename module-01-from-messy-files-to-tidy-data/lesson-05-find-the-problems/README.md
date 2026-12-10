# Lesson 1.5: Find the problems before you fix them
**Video length:** about 11 minutes · **Practice:** 25 minutes · **Quiz:** 5 questions

## In this lesson
- Why we **inspect before we clean**
- `count()` to see every value in a column
- Finding impossible ages, day-first dates and duplicates
- Writing down a problem list

## Step files (`code/`)
Each file contains everything up to that step (your lesson 1.4 code, plus the new lines).
| File | What it adds | What it shows (week 2026-W40) |
|---|---|---|
| `step-01-count-state.R` | `count(raw, state)` | 9 different spellings of 5 states |
| `step-02-count-sex.R` | `count(raw, sex)` | 8 codes for 2 values |
| `step-03-outcome-status.R` | `count(raw, outcome)`, `count(raw, status)` | 3 missing values in each |
| `step-04-ages.R` | non-numeric and impossible ages | `unknown`, blanks, `999`, `150` |
| `step-05-dates.R` | rows with day-first dates | e.g. `28/09/2026` |
| `step-06-duplicates.R` | duplicated rows and case IDs | 3 duplicated rows |
| `step-07-notes.R` | a written problem list | your findings |

## The key function: `count()`
```r
count(raw, state)
```
It lists every different value in the column and how many times it appears. It is the fastest way to see messy categories.

## What we found in week 2026-W40
| Column | Problem | Example |
|---|---|---|
| `state` | Same state written many ways | `Borno`, `BORNO`, `borno`, `Borno State` |
| `sex` | Eight codes for two values | `F`, `Female`, `female`, `f`, `M`, `Male`, `male`, `m` |
| `outcome`, `status` | Blank (missing) values | 3 each |
| `age` | Text instead of a number, and impossible values | `unknown`, blank, `999`, `150` |
| `report_date`, `onset_date` | Two formats | `2026-09-29` and `29/09/2026` |
| whole rows | Duplicates (double entry) | 3 rows entered twice |

## Why inspect first?
If you start cleaning without looking, you fix what you *imagine* is wrong and miss what actually is. A problem list also tells you **which fixes to write** in lessons 1.6 and 1.7.

## A note on blanks
`read_csv` already turns empty cells into `NA` (R's "missing"). That is why blank outcomes show up as `<NA>` in `count()`.

## Common mistakes
| Problem | Fix |
|---|---|
| `count()` shows only a few rows | Normal for small tables. Use `count(raw, state) |> print(n = Inf)` to print them all |
| Warning: NAs introduced by coercion | Expected when ages like `unknown` become numbers. That is why we wrap `as.numeric()` in `suppressWarnings()` here |
| You only checked one column | Check every column that matters: state, sex, age, dates, outcome, status |

## Next
Lesson 1.6: clean the states and sex.
