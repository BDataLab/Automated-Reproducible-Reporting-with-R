# Exercise 4.4: a clean table with a caption
**Time:** 25 minutes · **Files:** `starter.qmd`, `check.R`

## What to do
Add a table of cases by **status** (Confirmed and Suspected):
1. label `tbl-status`, caption `Cases by status.`
2. column names `Status`, `Cases` and `% of all cases`
3. a sentence that refers to it with `@tbl-status`

## How to run it
1. Copy `starter.qmd` to `reports/exercise.qmd` in your project and `check.R` to `scripts/check-exercise.R`.
2. Do the TODOs in `exercise.qmd`. Press **Render** to look at your PDF.
3. Run `check-exercise.R`: it renders your report and ticks what it finds.

If you did not follow the lessons, first copy the files in this lesson's `code/end/` folder into your project (and `R/epi_functions.R` from Module 3).

## What you should see
```
  ✔ the report renders to a PDF without errors
  ✔ the table has the label tbl-status
  ✔ the caption is 'Cases by status.'
  ✔ the table shows Confirmed 305 and Suspected 542
  ✔ the column names are Status, Cases and % of all cases
  ✔ the text refers to the table with @tbl-status

All 6 checks passed. Well done!
```

## Hints
<details><summary>Hint 1</summary>

A table chunk needs `#| label: tbl-status` and `#| tbl-cap: "..."`. The table itself is `kable(count_pct(linelist, status))`.
</details>

<details><summary>Hint 2</summary>

Rename the columns with `kable(..., col.names = c("Status", "Cases", "% of all cases"))`.
</details>

<details><summary>Hint 3: the full solution</summary>

````
```{r}
#| label: tbl-status
#| tbl-cap: "Cases by status."
kable(count_pct(linelist, status),
      col.names = c("Status", "Cases", "% of all cases"),
      align = "lrr")
```
````
</details>

## Stretch (optional)
Make the same table for `sex`, with the label `tbl-sex`. Refer to both tables in one sentence.
