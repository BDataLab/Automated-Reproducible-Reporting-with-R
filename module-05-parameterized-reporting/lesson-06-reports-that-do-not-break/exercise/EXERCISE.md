# Exercise 5.6: check the week before you render
**Time:** 20 minutes · **Files:** `starter.R`, `check.R`

## What to do
Write a function `check_week_format(week_to)` that returns `TRUE` when the text looks like a week (four digits, `-W`, two digits, for example `2026-W40`) and `FALSE` otherwise.

It must give `FALSE` for `"2026-40"`, `"W40"`, `"2026-W4"` and `"2026-W040"`.

## How to run it
Copy `starter.R` to `scripts/exercise.R` and `check.R` to `scripts/check-exercise.R`. Write the function, then run `check-exercise.R`: it loads your script and tests the function.

If you did not follow the lessons, first copy the files in this lesson's `code/end/` folder into your project (and `R/epi_functions.R` from Module 3, and `reports/logo.png` from Module 4).

## What you should see
```
  ✔ the script loads and defines check_week_format()
  ✔ 2026-W40 is a good week
  ✔ 2026-40, W40, 2026-W4 and 2026-W040 are bad weeks
  ✔ a bad value gives FALSE, never an error (even NA)

All 4 checks passed. Well done!
```

## Hints
<details><summary>Hint 1</summary>

`grepl(pattern, x)` tells whether the text matches a pattern. The pattern for a week starts with `^` and ends with `$`.
</details>

<details><summary>Hint 2</summary>

Four digits: `\\d{4}`. Then `-W`. Then two digits: `\\d{2}`. So the pattern is `"^\\d{4}-W\\d{2}$"`. In R, write each backslash twice.
</details>

<details><summary>Hint 3: the full solution</summary>

````
check_week_format <- function(week_to) {
  grepl("^\\d{4}-W\\d{2}$", week_to)
}
````
</details>

## Stretch (optional)
Use the function at the top of `render_report()`: stop with a clear message when the week is not good.
