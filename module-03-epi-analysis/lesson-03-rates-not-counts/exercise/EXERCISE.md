# Exercise 3.3: rates for the latest week
**Time:** 25 minutes · **File:** `starter.R`

## What to do
1. Write `per_100k(cases, population)`: cases per 100,000 people, rounded to one decimal. It must work on whole columns.
2. Make `latest_rates`: for the **latest week** in the data, one row per state with `state`, `cases` and `rate` (cases per 100,000), most cases first. A state with no cases that week must show 0, not disappear.

## How to run it
Copy `starter.R` into your project's `scripts/` folder, fill in the TODOs, and run the whole file. If you did not follow the lessons, first copy the files in this lesson's `code/end/` folder into your project (the data are in `data/clean/` and `data/reference/`).

## What you should see
```
  ✔ per_100k(276, 4171104) is 6.6
  ✔ per_100k() works on whole columns
  ✔ latest_rates has all 6 states
  ✔ Niger had 28 cases in the latest week, a rate of 0.7
  ✔ Kano shows 0 cases, not a missing row
  ✔ the table starts with Niger (most cases)

All 6 checks passed. Well done!
```

## Hints
<details><summary>Hint 1</summary>

`per_100k()` is one line: `round(cases / population * 100000, 1)`.
</details>

<details><summary>Hint 2</summary>

Start from `population` or use `right_join(population, by = "state")`, so that every state stays. Then `coalesce(cases, 0L)` turns the missing counts into 0.
</details>

<details><summary>Hint 3: the full solution</summary>

```r
per_100k <- function(cases, population) {
  round(cases / population * 100000, 1)
}

latest <- max(linelist$epi_week)
latest_rates <- linelist |>
  filter(epi_week == latest) |>
  count(state, name = "cases") |>
  right_join(population, by = "state") |>
  mutate(cases = coalesce(cases, 0L),
         rate  = per_100k(cases, population)) |>
  select(state, cases, rate) |>
  arrange(desc(cases))
```
</details>

## Stretch (optional)
Rates for one week are small numbers. Why might you prefer a 4-week rate for decisions? Try it.
