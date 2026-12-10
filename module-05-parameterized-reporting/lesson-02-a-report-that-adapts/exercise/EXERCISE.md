# Exercise 5.2: a sentence for state reports only
**Time:** 25 minutes · **Files:** `starter.qmd`, `check.R`

## What to do
The starter has the flag `is_all` and the number `share` (the percent of all cases in the chosen state). Add a chunk that prints, **only in a report about one state**:

`Kano accounts for 13.7% of all 847 cases.`

In the report for `"All"` the sentence must not appear.

## How to run it
Copy `starter.qmd` to `reports/exercise.qmd` and `check.R` to `scripts/check-exercise.R`. Do the TODOs, press **Render** to look at your PDF, then run `check-exercise.R`: it renders your report with different parameters and ticks what it finds.

If you did not follow the lessons, first copy the files in this lesson's `code/end/` folder into your project (and `R/epi_functions.R` from Module 3, and `reports/logo.png` from Module 4).

## What you should see
```
  ✔ the Kano report renders
  ✔ the Kano report says: Kano accounts for 13.7% of all 847 cases.
  ✔ the report for All does not contain the sentence
  ✔ the chunk uses results: asis and eval with is_all

All 4 checks passed. Well done!
```

## Hints
<details><summary>Hint 1</summary>

A chunk can be skipped with the option `#| eval: !expr isFALSE(is_all)`. Look at the `tbl-lga` chunk in `code/end/reports/sitrep.qmd`.
</details>

<details><summary>Hint 2</summary>

Print text from a chunk with `#| results: asis` and `cat(sprintf(...))`. Use `%s` for the state and the percent, `%d` for the number of cases.
</details>

<details><summary>Hint 3: the full solution</summary>

````
```{r}
#| results: asis
#| eval: !expr isFALSE(is_all)
cat(sprintf("%s accounts for %s%% of all %d cases.", params$state, share, nrow(all_data)))
```
````
</details>

## Stretch (optional)
Show the sentence for "All" too: `All states: 847 cases`. Use `if (is_all) ... else ...` inside one chunk.
