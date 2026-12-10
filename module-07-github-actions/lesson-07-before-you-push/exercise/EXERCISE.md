# Exercise 7.7: Check the week first
**Time:** 20 minutes · **Files:** `starter.R`, `check.R`

## What to do
Open `starter.R`. A person types the week in the GitHub button. A typo would make seven failed reports. Write `valid_week(x)`: `TRUE` for a real week like `2026-W44`, `FALSE` for anything else. Use it in the preflight script in the stretch.

## How to run it
Copy `starter.R` to `scripts/exercise.R` and `check.R` to `scripts/check-exercise.R`. Do the TODOs, then run `check-exercise.R`: it runs your code and ticks what it finds.

If you did not follow the lessons, first copy the files in this lesson's `code/end/` folder into your project (with the files from Modules 3, 5 and 6 that the lesson needs).

## What you should see
```
Six ticks, for valid and not valid weeks.
```

## Hints
<details><summary>Hint 1</summary>

A pattern for the shape: `grepl("^[0-9]{4}-W[0-9]{2}$", x)`. The `^` and `$` mean the whole text must match.
</details>

<details><summary>Hint 2</summary>

After the shape, check the number: `as.integer(substr(x, 7, 8))` must be between 1 and 53. Return `FALSE` first for `NA` and for `""`.
</details>

<details><summary>Hint 3: the full solution</summary>

See `solution.R`.
</details>

## Stretch (optional)
In `scripts/07-preflight.R`, stop with a clear message when `week` is given and `valid_week(week)` is `FALSE`.
