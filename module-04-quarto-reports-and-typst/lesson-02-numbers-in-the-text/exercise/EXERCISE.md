# Exercise 4.2: numbers that cannot be mistyped
**Time:** 25 minutes · **Files:** `starter.qmd`, `check.R`

## What to do
The setup chunk computes `n_deaths` and `cfr_pct`. Write a sentence in the report that uses **inline R code** (not typed numbers):

`... deaths among ... cases (CFR ...%)`

It must read: `31 deaths were reported among 847 cases (CFR 3.7%).`

## How to run it
1. Copy `starter.qmd` to `reports/exercise.qmd` in your project and `check.R` to `scripts/check-exercise.R`.
2. Do the TODOs in `exercise.qmd`. Press **Render** to look at your PDF.
3. Run `check-exercise.R`: it renders your report and ticks what it finds.

If you did not follow the lessons, first copy the files in this lesson's `code/end/` folder into your project (and `R/epi_functions.R` from Module 3).

## What you should see
```
  ✔ the report renders to a PDF without errors
  ✔ the report contains the sentence '31 deaths were reported among 847 cases (CFR 3.7%).'
  ✔ the numbers come from inline code (at least 3 uses of `r ...`)
  ✔ the numbers are NOT typed by hand in the .qmd file

All 4 checks passed. Well done!
```

## Hints
<details><summary>Hint 1</summary>

Inline code is written as a backtick, the letter r, a space, the R expression, and a closing backtick: `` `r n_deaths` ``.
</details>

<details><summary>Hint 2</summary>

The sentence has three numbers: `n_deaths`, `n_cases` and `cfr_pct`. Use one inline code for each.
</details>

<details><summary>Hint 3: the full solution</summary>

````
`r n_deaths` deaths were reported among `r n_cases` cases (CFR `r cfr_pct`%).
````
</details>

## Stretch (optional)
Change the filter to Lagos only (`filter(linelist, state == "Lagos")`) in the setup chunk. Does the sentence update by itself?
