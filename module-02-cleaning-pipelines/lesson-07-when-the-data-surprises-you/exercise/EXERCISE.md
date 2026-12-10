# Exercise 2.7: set aside rows with an unknown state
**Time:** 25 minutes · **File:** `starter.R`

## What to do
Week 47 is in `data/raw/` and your pipeline copes with it. Now write `split_unknown_states(df)`: it returns a list with `good` (rows whose state is in `valid_states`) and `bad` (every other row, including a missing state). Then save the bad rows to `output/rejected_states.csv`.

The starter makes two cases of week 47 pretend to come from "Abuja", a state we do not report.

## How to run it
Copy `starter.R` into your project's `scripts/` folder, fill in the TODOs, and run the whole file. If you did not follow the lessons, first copy the files in this lesson's `code/end/` folder into your project.

## What you should see
```
  ✔ the 2 Abuja rows are set aside
  ✔ the other rows are kept
  ✔ a row with a missing state is also set aside
  ✔ output/rejected_states.csv was saved with 2 rows

All 4 checks passed. Well done!
```

## Hints
<details><summary>Hint 1</summary>

Look at `split_bad_rows()` in your `clean_linelist.R`. It makes a TRUE/FALSE vector called `bad`, and returns `df[!bad, ]` and `df[bad, ]`. Yours needs a different test for `bad`.
</details>

<details><summary>Hint 2</summary>

A row is bad when `is.na(df$state) | !df$state %in% valid_states`. Save with `write_csv(parts$bad, here("output", "rejected_states.csv"))` (create `output/` first if needed).
</details>

<details><summary>Hint 3: the full solution</summary>

```r
split_unknown_states <- function(df) {
  bad <- is.na(df$state) | !df$state %in% valid_states
  list(good = df[!bad, ], bad = df[bad, ])
}

parts <- split_unknown_states(w47)

dir.create(here("output"), showWarnings = FALSE)
write_csv(parts$bad, here("output", "rejected_states.csv"))
```
</details>

## Stretch (optional)
When is it better to set rows aside, and when is it better to stop the pipeline? Write two sentences. (Module 3 will use this idea.)
