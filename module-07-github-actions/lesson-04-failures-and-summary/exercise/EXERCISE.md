# Exercise 7.4: The summary of a run
**Time:** 20 minutes · **Files:** `starter.R`, `check.R`

## What to do
Open `starter.R`. GitHub shows whatever Markdown you write to `$GITHUB_STEP_SUMMARY` on the page of the run. Write the function `summary_md(manifest)` that turns the manifest into those lines.

## How to run it
Copy `starter.R` to `scripts/exercise.R` and `check.R` to `scripts/check-exercise.R`. Do the TODOs, then run `check-exercise.R`: it runs your code and ticks what it finds.

If you did not follow the lessons, first copy the files in this lesson's `code/end/` folder into your project (with the files from Modules 3, 5 and 6 that the lesson needs).

## What you should see
```
Five ticks: lines of text, the heading, the sentence with the counts, the table header and one row for each report.
```

## Hints
<details><summary>Hint 1</summary>

`sprintf()` is vectorised: `sprintf("| %s | %s |", manifest$state, manifest$status)` gives one line for each report.
</details>

<details><summary>Hint 2</summary>

Count with `sum(manifest$status == "ok")` and `sum(manifest$status != "ok")`. The sentence uses `nrow(manifest)` and `manifest$week_to[1]`.
</details>

<details><summary>Hint 3: the full solution</summary>

See `solution.R`.
</details>

## Stretch (optional)
Add a line `Slowest report: Borno (6.1 s)` from the `seconds` column.
