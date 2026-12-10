# Exercise 3.6: moving average and percent change
**Time:** 20 minutes · **File:** `starter.R`

## What to do
Write two small helpers that work on a whole column of numbers:
1. `three_week_avg(x)`: the average of each value and the two before it (the first two results are `NA`), rounded to one decimal
2. `pct_change(x)`: the percent change from the previous value (the first is `NA`), rounded to one decimal

Then use them to find the **highest 3-week average** in the weekly case counts.

## How to run it
Copy `starter.R` into your project's `scripts/` folder, fill in the TODOs, and run the whole file. If you did not follow the lessons, first copy the files in this lesson's `code/end/` folder into your project (the data are in `data/clean/` and `data/reference/`).

## What you should see
```
  ✔ three_week_avg(c(10, 20, 30, 40)) is NA, NA, 20, 30
  ✔ pct_change(c(10, 20, 30, 40)) is NA, 100, 50, 33.3
  ✔ the 3-week average is rounded to one decimal
  ✔ the highest 3-week average in the real data is 95.7

All 4 checks passed. Well done!
```

## Hints
<details><summary>Hint 1</summary>

`lag(x)` is the previous value, `lag(x, 2)` the one before that. Add the three, divide by 3.
</details>

<details><summary>Hint 2</summary>

Missing values spread: if `lag()` gives `NA`, the sum is `NA`. That is what we want for the first two weeks. `max(..., na.rm = TRUE)` ignores them.
</details>

<details><summary>Hint 3: the full solution</summary>

```r
three_week_avg <- function(x) {
  round((x + lag(x) + lag(x, 2)) / 3, 1)
}
pct_change <- function(x) {
  round((x / lag(x) - 1) * 100, 1)
}
weekly <- count(linelist, epi_week, name = "cases")
highest_avg <- max(three_week_avg(weekly$cases), na.rm = TRUE)
```
</details>

## Stretch (optional)
Why does a moving average lag behind the real peak (W42)? When is that a good thing, and when a bad thing?
