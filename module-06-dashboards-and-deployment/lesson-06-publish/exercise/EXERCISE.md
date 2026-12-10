# Exercise 6.6: Is it ready to publish?
**Time:** 25 minutes · **Files:** `starter.R`, `check.R`

## What to do
Open `starter.R`. Write the function `publish_ready(dir)`: it looks at a folder and gives back `TRUE` when the folder is ready for the web (it has `index.html` and `.nojekyll`, no link is broken, and no page points to a file on your own computer), and `FALSE` otherwise.

## How to run it
Copy `starter.R` to `scripts/exercise.R` and `check.R` to `scripts/check-exercise.R`. Do the TODOs, then run `check-exercise.R`: it runs your code and ticks what it finds.

If you did not follow the lessons, first copy the files in this lesson's `code/end/` folder into your project (and the files from the earlier modules: `R/epi_functions.R` from Module 3, and the Module 5 end files).

## What you should see
```
Five ticks: one good folder that is ready, and four bad folders that are not.
```

## Hints
<details><summary>Hint 1</summary>

You have all the pieces: `file.exists()`, and `check_links(dir)`, which returns one row for each broken link.
</details>

<details><summary>Hint 2</summary>

Use `&&` between the four tests, so the answer is `TRUE` only if all are true. To look for `file:///`, read the pages with `readLines()` and use `grepl("file:///", html, fixed = TRUE)`.
</details>

<details><summary>Hint 3: the full solution</summary>

See `solution.R`. The key lines are `file.exists(file.path(dir, ".nojekyll"))`, `nrow(check_links(dir)) == 0` and `!any(grepl("file:///", html, fixed = TRUE))`.
</details>

## Stretch (optional)
Make the function say **why** it is not ready: return `FALSE` with an attribute `reason`, or print a line for every problem.
