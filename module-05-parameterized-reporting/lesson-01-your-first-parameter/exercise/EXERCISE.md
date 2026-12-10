# Exercise 5.1: a report that follows its parameter
**Time:** 20 minutes · **Files:** `starter.qmd`, `check.R`

## What to do
The starter report has a parameter `state`, but it ignores it. Make it follow the parameter:
1. filter `linelist` to `params$state`, unless the state is `"All"`
2. write the sentence `Cases in <state>: <number>.` with **inline code** (for example `Cases in Kano: 116.`)

## How to run it
Copy `starter.qmd` to `reports/exercise.qmd` and `check.R` to `scripts/check-exercise.R`. Do the TODOs, press **Render** to look at your PDF, then run `check-exercise.R`: it renders your report with different parameters and ticks what it finds.

If you did not follow the lessons, first copy the files in this lesson's `code/end/` folder into your project (and `R/epi_functions.R` from Module 3, and `reports/logo.png` from Module 4).

## What you should see
```
  ✔ the report renders for state = Kano
  ✔ for Kano the sentence says: Cases in Kano: 116.
  ✔ for All it says: Cases in All: 847.
  ✔ the number is not typed by hand

All 4 checks passed. Well done!
```

## Hints
<details><summary>Hint 1</summary>

`filter(all_data, state == params$state)` keeps one state. Use `if (params$state == "All") ... else ...` to keep everything for "All".
</details>

<details><summary>Hint 2</summary>

The sentence needs two inline codes: `` `r params$state` `` and `` `r nrow(linelist)` ``.
</details>

<details><summary>Hint 3: the full solution</summary>

````
linelist <- if (params$state == "All") all_data else filter(all_data, state == params$state)

Cases in `r params$state`: `r nrow(linelist)`.
````
</details>

## Stretch (optional)
Add a second parameter `week_to` and filter the cases up to that week too.
