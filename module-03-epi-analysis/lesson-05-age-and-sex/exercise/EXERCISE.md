# Exercise 3.5: age groups of your own
**Time:** 20 minutes · **File:** `starter.R`

## What to do
1. Write `add_age_group(df)`: add an `age_group` column with the groups `0-4`, `5-14`, `15-44`, `45-64` and `65+` (in that order).
2. Write `percent_under_15(df)`: the percentage of cases aged under 15, one decimal.

## How to run it
Copy `starter.R` into your project's `scripts/` folder, fill in the TODOs, and run the whole file. If you did not follow the lessons, first copy the files in this lesson's `code/end/` folder into your project (the data are in `data/clean/` and `data/reference/`).

## What you should see
```
  ✔ there is an age_group column
  ✔ the groups are in the right order
  ✔ counts per group: 19, 158, 478, 127, 65
  ✔ an age of exactly 4 is in 0-4 and 5 is in 5-14
  ✔ 20.9 percent of cases are under 15

All 5 checks passed. Well done!
```

## Hints
<details><summary>Hint 1</summary>

`cut(age, breaks = c(-Inf, 4, 14, 44, 64, Inf), labels = c(...))`: with these breaks each group includes its upper limit, so age 4 is in `0-4`.
</details>

<details><summary>Hint 2</summary>

For the percentage: `mean(df$age < 15, na.rm = TRUE)` is the share of TRUE values. Multiply by 100 and round.
</details>

<details><summary>Hint 3: the full solution</summary>

```r
add_age_group <- function(df) {
  df |>
    mutate(age_group = cut(age, breaks = c(-Inf, 4, 14, 44, 64, Inf),
                           labels = c("0-4", "5-14", "15-44", "45-64", "65+")))
}

percent_under_15 <- function(df) {
  round(mean(df$age < 15, na.rm = TRUE) * 100, 1)
}
```
</details>

## Stretch (optional)
Change the breaks to 0-9, 10-19, 20-29 ... (10-year groups). How does the pyramid change?
