# Exercise 6.4: Only the newest reports
**Time:** 20 minutes · **Files:** `starter.R`, `check.R`

## What to do
Open `starter.R`. A manifest can list the reports of several weeks, and some may have failed. Write the function `latest_reports(manifest)`: it returns only the rows of the **newest week** whose **status is `"ok"`**.

## How to run it
Copy `starter.R` to `scripts/exercise.R` and `check.R` to `scripts/check-exercise.R`. Do the TODOs, then run `check-exercise.R`: it runs your code and ticks what it finds.

If you did not follow the lessons, first copy the files in this lesson's `code/end/` folder into your project (and the files from the earlier modules: `R/epi_functions.R` from Module 3, and the Module 5 end files).

## What you should see
```
Five ticks: a table; only 2026-W46; no failed report; two rows; and `reports_table()` accepts the result.
```

## Hints
<details><summary>Hint 1</summary>

First keep the rows with `status == "ok"`. Then find the newest week with `max(week_to)`: weeks like `2026-W46` sort correctly as text.
</details>

<details><summary>Hint 2</summary>

`ok <- manifest[manifest$status == "ok", ]`, then `ok[ok$week_to == max(ok$week_to), ]`. Doing the two steps in this order matters: a week where only failed reports exist should not count as the newest.
</details>

<details><summary>Hint 3: the full solution</summary>

````
latest_reports <- function(manifest) {
  ok <- manifest[manifest$status == "ok", ]
  ok[ok$week_to == max(ok$week_to), ]
}
````
</details>

## Stretch (optional)
Make `latest_reports()` take a second argument, `n_weeks = 1`, to keep the newest `n_weeks` weeks.
