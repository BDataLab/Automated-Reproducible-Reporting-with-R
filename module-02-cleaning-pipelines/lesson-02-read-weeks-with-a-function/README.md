# Lesson 2.2: Read weeks with a function
**Video length:** about 9 minutes · **Practice:** 20 minutes · **Quiz:** 5 questions

## In this lesson
- A function that **reads** one weekly file (`read_raw_week()`) and remembers where each row came from
- A function that builds the **file path** from a week name (`week_file()`)
- Shorten the pipeline to three clear lines

## Step files (`code/`)
| Folder | What it adds | Check result |
|---|---|---|
| `step-01-read-function/` | `read_raw_week(path)` in `R/clean_linelist.R` | adds a `source_file` column |
| `step-02-week-file/` | `week_file(week)` | `week_file("2026-W40")` gives the path of the W40 file |
| `step-03-short-pipeline/` | the pipeline uses both functions | still 98 clean rows for W40 |

## The code you write
```r
read_raw_week <- function(path) {
  read_csv(path, col_types = cols(.default = col_character())) |>
    mutate(source_file = basename(path), .before = 1)
}

week_file <- function(week) {
  here("data", "raw", paste0("linelist_", week, ".csv"))
}
```
```r
week  <- "2026-W40"
raw   <- week_file(week) |> read_raw_week()
clean <- clean_linelist(raw)
```

## The ideas
| Idea | Meaning |
|---|---|
| `basename(path)` | The file name without the folder |
| `source_file` column | Every row remembers its file: useful when you stack 12 weeks and need to find a problem |
| `paste0()` | Glue text pieces together with no space |
| `.before = 1` | Put the new column first |
| small functions | Each does one job and has one name |

## Why a `source_file` column?
Later we stack all weeks into one table. If a row looks wrong, `source_file` tells you which file to open.

## Common mistakes
| Problem | Fix |
|---|---|
| `'...' does not exist` | The week name is wrong. Names look like `2026-W40` |
| Numbers become text unexpectedly | On purpose: we read everything as text and let `clean_linelist()` convert |
| `source_file` is missing | You read with `read_csv()` directly instead of `read_raw_week()` |

## Next
Lesson 2.3: read **all** the weeks in one run.
