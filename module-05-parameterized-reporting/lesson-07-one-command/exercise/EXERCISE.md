# Exercise 5.7: choose the state on the command line
**Time:** 20 minutes · **Files:** `starter.R`, `check.R`

## What to do
Write a script that takes a **state** from the command line and makes that one report:

`Rscript scripts/exercise.R Niger` makes `sitrep_2026-W46_Niger.pdf`. With no argument it makes the report for `All`.

## How to run it
Copy `starter.R` to `scripts/exercise.R` and `check.R` to `scripts/check-exercise.R`. Do the TODO, then run `check-exercise.R`: it runs your script with an argument and with none.

If you did not follow the lessons, first copy the files in this lesson's `code/end/` folder into your project (and `R/epi_functions.R` from Module 3, and `reports/logo.png` from Module 4).

## What you should see
```
  ✔ the script runs with the argument Niger
  ✔ output/reports/sitrep_2026-W46_Niger.pdf exists
  ✔ the script runs with no argument
  ✔ output/reports/sitrep_2026-W46_All.pdf exists

All 4 checks passed. Well done!
```

## Hints
<details><summary>Hint 1</summary>

`commandArgs(trailingOnly = TRUE)` gives what you typed after the file name, as a vector of text.
</details>

<details><summary>Hint 2</summary>

`state <- if (length(args) >= 1) args[1] else "All"`, then `render_report(state)`.
</details>

<details><summary>Hint 3: the full solution</summary>

````
library(here)
source(here("R", "render_helpers.R"))

args  <- commandArgs(trailingOnly = TRUE)
state <- if (length(args) >= 1) args[1] else "All"
render_report(state)
````
</details>

## Stretch (optional)
Make the script print `Rendered <state>: ok` or `failed`, using the row that `render_report()` returns, and quit with status 1 when it failed.
