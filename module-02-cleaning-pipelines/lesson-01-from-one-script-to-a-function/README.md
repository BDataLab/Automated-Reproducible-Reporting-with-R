# Lesson 2.1: From one script to a function
**Video length:** about 12 minutes · **Practice:** 25 minutes · **Quiz:** 5 questions

## In this lesson
- Why a copied script is a trap, and what a **function** fixes
- Move the Module 1 cleaning chain into `clean_linelist <- function(raw)` in its own file, `R/clean_linelist.R`
- Load it with `source(here("R", "clean_linelist.R"))` and use it on one week
- Prove it still matches the answer key
- Give the function an **argument** (`max_age`) with a default value

## Step files (`code/`)
Each folder holds only the files that exist at that point. Copy them into your project.

| Folder | What it adds | Check result |
|---|---|---|
| `step-01-function/` | `R/clean_linelist.R` with `clean_linelist()` | file only defines the function |
| `step-02-use-it/` | `scripts/02-pipeline.R` reads W40 and calls the function | `Rows after cleaning: 98` |
| `step-03-compare-with-key/` | compares with `data/clean/linelist_clean.csv` | `Matches the answer key for 2026-W40 (98 cases)` |
| `step-04-argument/` | `max_age = 110` argument, tried with 60 | `Missing ages: 5 with max_age = 110, 15 with max_age = 60` |

## The code you write
```r
# R/clean_linelist.R
clean_linelist <- function(raw, max_age = 110) {
  raw |>
    mutate(across(everything(), ~ str_squish(.x))) |>
    # ... the same steps as Module 1 ...
    distinct(case_id, .keep_all = TRUE) |>
    mutate(epi_week = format(report_date, "%G-W%V"), .before = report_date)
}
```
```r
# scripts/02-pipeline.R
source(here("R", "clean_linelist.R"))
clean <- clean_linelist(raw)
```

## The ideas
| Idea | Meaning |
|---|---|
| function | A named recipe: input in, result out |
| argument | An input you give the function (`raw`, `max_age`) |
| default value | What an argument is when you do not set it (`max_age = 110`) |
| `source()` | Run another file, so its functions become available |
| `here()` | Build a file path from the project folder, on any computer |
| return value | The last expression in `{ }` is what comes back |

## Why functions?
In Module 1 you changed `week <- "2026-W40"` and ran everything again. With 12 weeks that means 12 copies of the logic. A function means **one** copy: fix it once and every week benefits.

## Common mistakes
| Problem | Fix |
|---|---|
| `could not find function "clean_linelist"` | You did not run `source(...)`, or the file path is wrong. Check the working folder (`here()` prints it) |
| Nothing is printed when you `source()` the file | Correct: the file only **defines** the function. Calling it is a separate step |
| `object 'raw' not found` inside the function | Use the **argument name** inside the function, not a table from outside |
| You edited the function but the old version runs | Run `source(...)` again after every change |

## Next
Lesson 2.2: functions to find and read the weekly files.
