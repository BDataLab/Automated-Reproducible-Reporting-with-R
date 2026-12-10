# Exercise 5.5: a report as of an earlier week
**Time:** 20 minutes · **Files:** `starter.R`, `check.R`

## What to do
Make the report for **Lagos** as of the week **2026-W40** and print its path. The file must be called `sitrep_2026-W40_Lagos.pdf`. Then make the report for the whole country as of the same week.

## How to run it
Copy `starter.R` to `scripts/exercise.R` and `check.R` to `scripts/check-exercise.R`. Do the TODOs, then run `check-exercise.R`: it runs your script and ticks what it finds.

If you did not follow the lessons, first copy the files in this lesson's `code/end/` folder into your project (and `R/epi_functions.R` from Module 3, and `reports/logo.png` from Module 4).

## What you should see
```
  ✔ the script runs without an error
  ✔ output/reports/sitrep_2026-W40_Lagos.pdf exists
  ✔ output/reports/sitrep_2026-W40_All.pdf exists
  ✔ no report was made for 2026-W46

All 4 checks passed. Well done!
```

## Hints
<details><summary>Hint 1</summary>

`render_report()` has a second argument, `week_to`.
</details>

<details><summary>Hint 2</summary>

Call it twice: `render_report("Lagos", week_to = "2026-W40")` and `render_report("All", week_to = "2026-W40")`.
</details>

<details><summary>Hint 3: the full solution</summary>

````
library(here)
source(here("R", "render_helpers.R"))

render_report("Lagos", week_to = "2026-W40")
render_report("All",   week_to = "2026-W40")
````
</details>

## Stretch (optional)
Make it a loop over the weeks 2026-W38, W39 and W40 for Lagos (three reports).
