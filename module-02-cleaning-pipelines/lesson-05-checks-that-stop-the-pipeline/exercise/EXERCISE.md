# Exercise 2.5: write a new check
**Time:** 25 minutes · **File:** `starter.R`

## What to do
Write `check_epi_week_format(df)`. Every `epi_week` must look like `2026-W40`. If any value is wrong (or missing), `stop()` with a message that starts with `epi_week` and lists the wrong values. If all are fine, return the data unchanged.

## How to run it
Copy `starter.R` into your project's `scripts/` folder, fill in the TODOs, and run the whole file. If you did not follow the lessons, first copy the files in this lesson's `code/end/` folder into your project.

## What you should see
```
  ✔ good epi weeks pass and the data come back unchanged
  ✔ bad epi weeks stop the code
  ✔ the message says epi_week and lists the bad values (2026-40 and W41)
  ✔ a missing epi_week (NA) also stops the code

All 4 checks passed. Well done!
```

## Hints
<details><summary>Hint 1</summary>

`str_detect(x, "^[0-9]{4}-W[0-9]{2}$")` is TRUE for text like `2026-W40`. `^` is the start, `$` the end, `[0-9]{4}` is four digits. A missing value must also count as wrong.
</details>

<details><summary>Hint 2</summary>

Find the wrong values: `wrong <- df$epi_week[is.na(df$epi_week) | !str_detect(df$epi_week, pattern)]`. If `length(wrong) > 0`, call `stop(...)`. Copy the style of `validate_linelist()`.
</details>

<details><summary>Hint 3: the full solution</summary>

```r
check_epi_week_format <- function(df) {
  wrong <- df$epi_week[is.na(df$epi_week) | !str_detect(df$epi_week, "^[0-9]{4}-W[0-9]{2}$")]
  if (length(wrong) > 0) {
    stop("epi_week looks wrong: ", paste(unique(wrong), collapse = ", "), call. = FALSE)
  }
  invisible(df)
}
```
</details>

## Stretch (optional)
Why is `is.na(...) |` needed? Remove it and test with `NA`: what happens inside `str_detect()` and `if`?
