# Exercise 5.3: render the Lagos report from R
**Time:** 20 minutes · **Files:** `starter.R`, `check.R`

## What to do
Write a script that makes the report for **Lagos** with `render_report()` and prints where the PDF was saved: `Saved output/reports/sitrep_2026-W46_Lagos.pdf` (the full path is fine).

## How to run it
Copy `starter.R` to `scripts/exercise.R` and `check.R` to `scripts/check-exercise.R`. Do the TODOs, then run `check-exercise.R`: it runs your script and ticks what it finds.

If you did not follow the lessons, first copy the files in this lesson's `code/end/` folder into your project (and `R/epi_functions.R` from Module 3, and `reports/logo.png` from Module 4).

## What you should see
```
  ✔ the script runs without an error
  ✔ it made output/reports/sitrep_2026-W46_Lagos.pdf
  ✔ the PDF is a real report (bigger than 20 kB)
  ✔ the script printed where it saved the PDF

All 4 checks passed. Well done!
```

## Hints
<details><summary>Hint 1</summary>

`source(here("R", "render_helpers.R"))` loads the function. Then call `render_report("Lagos")`.
</details>

<details><summary>Hint 2</summary>

`render_report()` returns the path of the PDF. Keep it in an object and print it with `cat("Saved", path, "\n")`.
</details>

<details><summary>Hint 3: the full solution</summary>

````
library(here)
source(here("R", "render_helpers.R"))

path <- render_report("Lagos")
cat("Saved", path, "\n")
````
</details>

## Stretch (optional)
Print only the file name with `basename(path)`.
