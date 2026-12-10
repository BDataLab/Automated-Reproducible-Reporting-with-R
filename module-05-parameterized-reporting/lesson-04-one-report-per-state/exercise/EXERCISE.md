# Exercise 5.4: two reports in one loop
**Time:** 25 minutes · **Files:** `starter.R`, `check.R`

## What to do
Make the reports for **Kano** and **Niger** with one loop, collect what `render_report()` returns in a table called `results`, and save it as `output/reports/exercise-results.csv`.

## How to run it
Copy `starter.R` to `scripts/exercise.R` and `check.R` to `scripts/check-exercise.R`. Do the TODOs, then run `check-exercise.R`: it runs your script and ticks what it finds.

If you did not follow the lessons, first copy the files in this lesson's `code/end/` folder into your project (and `R/epi_functions.R` from Module 3, and `reports/logo.png` from Module 4).

## What you should see
```
  ✔ the script runs without an error
  ✔ both PDFs exist: Kano and Niger
  ✔ exercise-results.csv has 2 rows and the columns state, week_to, file, seconds
  ✔ the results list Kano and Niger

All 4 checks passed. Well done!
```

## Hints
<details><summary>Hint 1</summary>

`map(c("Kano", "Niger"), render_report)` returns a list of one-row tables. `list_rbind()` stacks them.
</details>

<details><summary>Hint 2</summary>

`write_csv(results, here("output", "reports", "exercise-results.csv"))` saves the table. Load `readr` and `purrr` first.
</details>

<details><summary>Hint 3: the full solution</summary>

````
library(here)
library(readr)
library(purrr)
source(here("R", "render_helpers.R"))

results <- map(c("Kano", "Niger"), render_report) |> list_rbind()
write_csv(results, here("output", "reports", "exercise-results.csv"))
````
</details>

## Stretch (optional)
Take the states from the data instead of typing them: the two states with the fewest cases.
