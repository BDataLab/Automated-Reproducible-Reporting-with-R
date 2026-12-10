# Exercise 6.3: Tabs for the top three states
**Time:** 25 minutes · **Files:** `starter.qmd`, `check.R`

## What to do
Open `starter.qmd`. The code finds the three states with the most cases, but the loop is missing. Write a loop that makes **one tab for each of the three states**, each with the epi curve of that state.

## How to run it
Copy `starter.qmd` to `site/exercise.qmd` and `check.R` to `scripts/check-exercise.R`. Do the TODOs, press **Render** to look at your dashboard, then run `check-exercise.R`: it renders your page and ticks what it finds.

If you did not follow the lessons, first copy the files in this lesson's `code/end/` folder into your project (and the files from the earlier modules: `R/epi_functions.R` from Module 3, and the Module 5 end files).

## What you should see
```
A dashboard page with three tabs (Borno, Niger and Kano, if you sort by cases), each with one chart.
The check ticks all four items.
```

## Hints
<details><summary>Hint 1</summary>

The loop is in the lesson: `for (st in states) { cat("### ", st, "\n\n", sep = ""); print(...); cat("\n\n") }`. The chunk must have `#| results: asis`.
</details>

<details><summary>Hint 2</summary>

Change `states` to `top3`. The chart is `epi_curve(filter(linelist, state == st))`, and it must be inside `print()`, because nothing is printed automatically inside a loop.
</details>

<details><summary>Hint 3: the full solution</summary>

````
for (st in top3) {
  cat("### ", st, "\n\n", sep = "")
  print(epi_curve(filter(linelist, state == st)))
  cat("\n\n")
}
````
The full file is in `solution.qmd`.
</details>

## Stretch (optional)
Add one sentence in each tab, before the chart, with the number of cases of that state (`cat(sprintf(...))`).
