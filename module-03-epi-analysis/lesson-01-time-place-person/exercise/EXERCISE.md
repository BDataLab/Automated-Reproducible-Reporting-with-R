# Exercise 3.1: count cases your own way
**Time:** 20 minutes · **File:** `starter.R`

## What to do
1. Write `count_pct(df, ...)` yourself: count the cases for the columns you name, and add a `percent` column (percent of all cases, one decimal).
2. Use it to make `by_lga`: cases per LGA, most cases first. Which LGA is on top?

## How to run it
Copy `starter.R` into your project's `scripts/` folder, fill in the TODOs, and run the whole file. If you did not follow the lessons, first copy the files in this lesson's `code/end/` folder into your project (the data are in `data/clean/` and `data/reference/`).

## What you should see
```
  ✔ count_pct() gives the columns cases and percent
  ✔ Borno: 276 cases, 32.6 percent
  ✔ it works with another column too (Female: 448 cases, 52.9 percent)
  ✔ by_lga has Maiduguri first, with 117 cases (13.8 percent)

All 4 checks passed. Well done!
```

## Hints
<details><summary>Hint 1</summary>

`count(df, ..., name = "cases")` counts for any columns you pass in. The three dots `...` simply hand them on.
</details>

<details><summary>Hint 2</summary>

The percentage is `cases / sum(cases) * 100`, inside `mutate()`, rounded with `round(..., 1)`.
</details>

<details><summary>Hint 3: the full solution</summary>

```r
count_pct <- function(df, ...) {
  df |>
    count(..., name = "cases") |>
    mutate(percent = round(cases / sum(cases) * 100, 1))
}
by_lga <- count_pct(linelist, lga) |> arrange(desc(cases))
```
</details>

## Stretch (optional)
Count cases by `state` and `status` together: `count_pct(linelist, state, status)`. What does the percent column mean now?
