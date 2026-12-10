# Exercise 3.2: one state, one curve
**Time:** 25 minutes · **File:** `starter.R`

## What to do
1. Write `peak_week(df)`: the week with the most cases (as text).
2. Write `curve_for_state(df, state_name)`: an epi curve (bar chart) for **one** state, with the state name in the title.

## How to run it
Copy `starter.R` into your project's `scripts/` folder, fill in the TODOs, and run the whole file. If you did not follow the lessons, first copy the files in this lesson's `code/end/` folder into your project (the data are in `data/clean/` and `data/reference/`).

## What you should see
```
  ✔ the peak week of all cases is 2026-W42
  ✔ the peak week of Borno is 2026-W40
  ✔ curve_for_state() returns a ggplot
  ✔ the title contains the state name (Lagos)
  ✔ the tallest bar for Lagos is 31 cases

All 5 checks passed. Well done!
```

## Hints
<details><summary>Hint 1</summary>

`peak_week()`: count the cases per `epi_week`, then take the week at `which.max(cases)`.
</details>

<details><summary>Hint 2</summary>

`curve_for_state()`: `filter(state == state_name)`, then `count(epi_week, name = "cases")`, then `ggplot(aes(x = epi_week, y = cases)) + geom_col(fill = bdl_teal)`.
</details>

<details><summary>Hint 3: the full solution</summary>

```r
peak_week <- function(df) {
  weekly <- count(df, epi_week, name = "cases")
  weekly$epi_week[which.max(weekly$cases)]
}

curve_for_state <- function(df, state_name) {
  weekly <- df |> filter(state == state_name) |> count(epi_week, name = "cases")
  ggplot(weekly, aes(x = epi_week, y = cases)) +
    geom_col(fill = bdl_teal) +
    labs(title = paste("Cases by week:", state_name), x = "Epidemiological week", y = "Cases") +
    theme_minimal(base_size = 12)
}
```
</details>

## Stretch (optional)
Save the Niger curve with `ggsave()`. What does the shape tell you about where Niger is in its outbreak?
