# Lesson 3.1: Time, place and person
**Video length:** about 11 minutes · **Practice:** 25 minutes · **Quiz:** 5 questions

## In this lesson
- The three questions of descriptive epidemiology: **when**, **where**, **who**
- Load the clean line list (847 cases, 12 weeks) and check it
- Write `count_pct()`: count cases and add the percentage
- Answer the three questions with one function

## Step files (`code/`)
| Folder | What it adds | Check result |
|---|---|---|
| `step-01-load/` | `R/epi_functions.R` (libraries, colours) and `scripts/03-analysis.R` (loads the data) | `Cases: 847  Weeks: 12` |
| `step-02-count-function/` | `count_pct()` | function only |
| `step-03-time/` | cases per week | W35 23 cases (2.7%) ... W42 102 (12.0%) ... W46 52 (6.1%) |
| `step-04-place/` | cases per state | Borno 276 (32.6%), Enugu 184, Lagos 140, Kano 116, Niger 86, Rivers 45 (5.3%) |
| `step-05-person/` | sex and case status | Female 448 (52.9%), Male 399; Confirmed 305 (36.0%), Suspected 542 (64.0%) |

## The code you write
```r
count_pct <- function(df, ...) {
  df |>
    count(..., name = "cases") |>
    mutate(percent = round(cases / sum(cases) * 100, 1))
}
```
```r
by_week   <- count_pct(linelist, epi_week)
by_state  <- count_pct(linelist, state) |> arrange(desc(cases))
by_sex    <- count_pct(linelist, sex)
by_status <- count_pct(linelist, status)
```

## The ideas
| Idea | Meaning |
|---|---|
| time, place, person | The three questions every outbreak description starts with |
| `...` (dots) | Hands any columns you name on to `count()`, so one function works for week, state, sex... |
| `count(x, name = "cases")` | Counts rows per group and names the result column |
| percent of all cases | `cases / sum(cases) * 100` |
| the clean line list | `data/clean/linelist_clean.csv`: the 12 weeks cleaned in Module 2 |

## Where the data come from
This module reads `data/clean/linelist_clean.csv`, the answer key of Module 2 (W35 to W46). If you finished Module 2, your own `output/linelist_clean.csv` holds the same 847 cases for those weeks (plus week 47). Using the answer key means everybody gets the same numbers.

## Common mistakes
| Problem | Fix |
|---|---|
| `could not find function "count_pct"` | You did not `source(here("R", "epi_functions.R"))`, or you did not run it again after editing |
| `Cases:` prints 0 | Wrong working folder. Open the project (`.Rproj`) and check `here()` |
| Percentages do not add to 100 | Rounding: 32.6 + 21.7 + ... can differ from 100 by 0.1. That is normal |
| `there is no package called 'ggplot2'` | Run `install.packages(c("ggplot2", "tidyr", "purrr"))` once |

## Next
Lesson 3.2: the epi curve.
