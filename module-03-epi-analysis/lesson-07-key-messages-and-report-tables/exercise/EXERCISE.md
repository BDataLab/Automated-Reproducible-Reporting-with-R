# Exercise 3.7: sentences that write themselves
**Time:** 25 minutes · **File:** `starter.R`

## What to do
Write two functions that return one sentence each, built from the data with `sprintf()`:
1. `sentence_top_state(df)` returns exactly: `Borno reported the most cases: 276 of 847 (32.6%).`
2. `sentence_cfr(df)` returns exactly: `Overall, 31 of 847 cases died (CFR 3.7%).`

They must change automatically when the data change.

## How to run it
Copy `starter.R` into your project's `scripts/` folder, fill in the TODOs, and run the whole file. If you did not follow the lessons, first copy the files in this lesson's `code/end/` folder into your project (the data are in `data/clean/` and `data/reference/`).

## What you should see
```
  ✔ sentence_top_state() gives the exact sentence
  ✔ sentence_cfr() gives the exact sentence
  ✔ the sentences change with the data (Lagos only: 140 of 140)
  ✔ deaths are counted from the data (Lagos only: 10 of 140, 7.1%)

All 4 checks passed. Well done!
```

## Hints
<details><summary>Hint 1</summary>

`sprintf()` fills placeholders: `%s` for text, `%d` for whole numbers, `%.1f` for a number with one decimal. To print a real percent sign, write `%%`.
</details>

<details><summary>Hint 2</summary>

`count(df, state, sort = TRUE)[1, ]` is the first row (the state with most cases). Its count is in the column `n`.
</details>

<details><summary>Hint 3: the full solution</summary>

```r
sentence_top_state <- function(df) {
  top <- count(df, state, sort = TRUE)[1, ]
  sprintf("%s reported the most cases: %d of %d (%.1f%%).", top$state, top$n, nrow(df), top$n / nrow(df) * 100)
}

sentence_cfr <- function(df) {
  deaths <- sum(df$outcome == "Died", na.rm = TRUE)
  sprintf("Overall, %d of %d cases died (CFR %.1f%%).", deaths, nrow(df), deaths / nrow(df) * 100)
}
```
</details>

## Stretch (optional)
Add a sentence about the share of cases under 15 years (use `percent_under_15()` from exercise 3.5).
