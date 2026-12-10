# Exercise 4.6: a row of KPI boxes
**Time:** 25 minutes · **Files:** `starter.qmd`, `check.R`

## What to do
Add a row of **three KPI boxes** to the report with the helper `kpi_row()` from `R/report_helpers.R`:

| Value | Label |
|---|---|
| number of female cases | `Female cases` |
| number of male cases | `Male cases` |
| percent confirmed, with a `%` sign | `Confirmed` |

The three numbers are already computed in the starter. Do not type them by hand.

## How to run it
Copy `starter.qmd` to `reports/exercise.qmd` and `check.R` to `scripts/check-exercise.R`. Your project needs the files in `code/end/` of this lesson (the template and `R/report_helpers.R`) and `reports/logo.png`.

## What you should see
```
  ✔ the report renders to a PDF without errors
  ✔ there is a KPI box with 448 Female cases
  ✔ there is a KPI box with 399 Male cases
  ✔ there is a KPI box with 36% Confirmed
  ✔ the KPI boxes come from kpi_row() and the values are not typed by hand

All 5 checks passed. Well done!
```

## Hints
<details><summary>Hint 1</summary>

Look at the `kpis` chunk in `code/step-03-kpi-boxes/reports/sitrep.qmd`. It has `#| results: asis` and calls `cat(kpi_row(values = ..., labels = ...))`.
</details>

<details><summary>Hint 2</summary>

`values` is a vector: `c(n_female, n_male, paste0(pct_conf, "%"))`. `labels` is a vector of text of the same length.
</details>

<details><summary>Hint 3: the full solution</summary>

````
```{r}
#| results: asis
cat(kpi_row(
  values = c(n_female, n_male, paste0(pct_conf, "%")),
  labels = c("Female cases", "Male cases", "Confirmed")))
```
````
</details>

## Stretch (optional)
Make the third box a different colour. (Hint: `kpi()` in the template has a `color:` argument.)
