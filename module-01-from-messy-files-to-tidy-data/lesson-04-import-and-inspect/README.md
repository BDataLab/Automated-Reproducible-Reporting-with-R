# Lesson 1.4: Import and inspect the data
**Video length:** about 10 minutes · **Practice:** 20 minutes · **Quiz:** 4 questions

## In this lesson
- Start your first script, `scripts/01-clean.R`
- Load packages with `library()`
- Read a CSV file **as text**, and why
- Look at the data: `glimpse()`, `nrow()`, `ncol()`, `head()`
- The pipe `|>`: "and then"

## Step files (`code/`)
Each file holds everything up to that step. Run any of them from your project folder.
| File | What it adds |
|---|---|
| `step-01-libraries.R` | Header, the five packages, and `week <- "2026-W40"` |
| `step-02-import.R` | `raw <- read_csv(...)` with every column as text |
| `step-03-glimpse.R` | `glimpse(raw)` and the row and column counts |
| `step-04-peek.R` | `select()` and `head()` with the pipe |
| `end.R` | The same as the last step |

## The code you write
```r
library(readr)
library(dplyr)
library(stringr)
library(lubridate)
library(here)

week <- "2026-W40"   # the week we are cleaning

raw <- read_csv(here("data", "raw", paste0("linelist_", week, ".csv")),
                col_types = cols(.default = col_character()))

glimpse(raw)
cat("Rows:", nrow(raw), " Columns:", ncol(raw), "\n")

raw |>
  select(case_id, report_date, state, age, sex, outcome) |>
  head(8)
```

## Why read everything as text?
R can **guess** column types, and guesses wrongly when data are messy. For example, if some dates are `2026-09-29` and others `29/09/2026`, R may read them all as text or mangle some of them.
`col_types = cols(.default = col_character())` says: "read every column as plain text; I will convert them myself, carefully, later."

## What you should see
`Rows: 101  Columns: 9`, and columns `case_id, report_date, onset_date, state, lga, age, sex, status, outcome`.
Look closely at the first rows: the **sex** column holds `F`, `female`, `m`... and an **age** of `999`. You have already spotted problems.

## The pipe `|>`
Read it as **"and then"**: take `raw`, *and then* select six columns, *and then* show the first eight rows.

## Common mistakes
| Problem | Fix |
|---|---|
| `could not find function "read_csv"` | You forgot `library(readr)`, or have not run the library lines |
| `'data/raw/linelist_2026-W4.csv' does not exist` | A typo in `week`. It must look like `"2026-W40"` |
| `could not find function "here"` | Run `library(here)` |
| Rows is 0 | You may have opened the wrong file; check `week` |

## Next
Lesson 1.5: find the problems in the data.
