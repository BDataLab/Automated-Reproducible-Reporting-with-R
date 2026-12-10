# Exercise 6.7: The end of the script
**Time:** 20 minutes · **Files:** `starter.R`, `check.R`

## What to do
Open `starter.R`. Two small functions: `summary_line()` writes the last sentence of the build, and `exit_status()` gives the number the script quits with (0 = fine, 1 = something is wrong).

## How to run it
Copy `starter.R` to `scripts/exercise.R` and `check.R` to `scripts/check-exercise.R`. Do the TODOs, then run `check-exercise.R`: it runs your code and ticks what it finds.

If you did not follow the lessons, first copy the files in this lesson's `code/end/` folder into your project (and the files from the earlier modules: `R/epi_functions.R` from Module 3, and the Module 5 end files).

## What you should see
```
Five ticks: three sentences written exactly, and two exit statuses.
```

## Hints
<details><summary>Hint 1</summary>

`sprintf("Site for %s built in %.0f s: %d reports, %s", ...)`: `%s` is for text, `%d` for whole numbers and `%.0f` for a number with no decimals. Build the last part (`links`) first.
</details>

<details><summary>Hint 2</summary>

`links <- if (n_broken == 1) "1 broken link" else paste(n_broken, "broken links")`. And `exit_status` is `if (n_broken > 0) 1L else 0L`.
</details>

<details><summary>Hint 3: the full solution</summary>

See `solution.R`.
</details>

## Stretch (optional)
In `scripts/06-build-site.R`, replace the `cat(sprintf(...))` line by `cat(summary_line(...))` and the `quit()` line by `quit(status = exit_status(...))`.
