# Exercise 2.6: summarise the summary
**Time:** 20 minutes · **File:** `starter.R`

## What to do
You have the weekly summary (cases and deaths per week and state). Make:
1. `state_totals`: one row per state with `state`, `cases`, `deaths` and `cfr_pct` (deaths ÷ cases × 100, one decimal), most cases first
2. `busiest_week`: the week with the most cases in all states together

## How to run it
Copy `starter.R` into your project's `scripts/` folder, fill in the TODOs, and run the whole file. If you did not follow the lessons, first copy the files in this lesson's `code/end/` folder into your project.

## What you should see
```
  ✔ state_totals has one row per state, most cases first
  ✔ cases per state: 276, 184, 140, 116, 86, 45
  ✔ deaths per state: 6, 12, 10, 1, 1, 1
  ✔ cfr_pct (deaths / cases x 100, one decimal): 2.2, 6.5, 7.1, 0.9, 1.2, 2.2
  ✔ the busiest week is 2026-W42

All 5 checks passed. Well done!
```

## Hints
<details><summary>Hint 1</summary>

`group_by(state) |> summarise(cases = sum(cases), deaths = sum(deaths))` adds up all weeks. Then `mutate(cfr_pct = round(deaths / cases * 100, 1))`.
</details>

<details><summary>Hint 2</summary>

Sort with `arrange(desc(cases))`. For the busiest week, group by `epi_week`, add up the cases, and use `slice_max(cases, n = 1) |> pull(epi_week)`.
</details>

<details><summary>Hint 3: the full solution</summary>

```r
state_totals <- weekly_summary |>
  group_by(state) |>
  summarise(cases = sum(cases), deaths = sum(deaths), .groups = "drop") |>
  mutate(cfr_pct = round(deaths / cases * 100, 1)) |>
  arrange(desc(cases))

busiest_week <- weekly_summary |>
  group_by(epi_week) |>
  summarise(cases = sum(cases), .groups = "drop") |>
  slice_max(cases, n = 1) |>
  pull(epi_week)
```
</details>

## Stretch (optional)
CFR is based on very small numbers in some states (Kano has 1 death). Write one sentence about why a table like this needs care when shown to a manager.
