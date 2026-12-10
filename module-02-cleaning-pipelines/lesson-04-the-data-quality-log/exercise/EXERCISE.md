# Exercise 2.4: read your own data-quality log
**Time:** 20 minutes · **File:** `starter.R`

## What to do
The pipeline already builds `dq_log` (one row per file). Work with it:
1. add a `problems` column (the total problems per file)
2. `worst_file`: the file with the most problems
3. `problem_totals`: a named vector with the total of each problem type
4. `most_common`: the name of the most common problem

## How to run it
Copy `starter.R` into your project's `scripts/` folder, fill in the TODOs, and run the whole file. If you did not follow the lessons, first copy the files in this lesson's `code/end/` folder into your project.

## What you should see
```
  ✔ dq_log has a problems column
  ✔ W40 has 73 problems and W42 has 72
  ✔ the worst file is linelist_2026-W40.csv
  ✔ problem_totals has 8 entries, with 14 duplicate cases and 267 sex values recoded
  ✔ the most common problem is sex_recoded

All 5 checks passed. Well done!
```

## Hints
<details><summary>Hint 1</summary>

`problems` is the sum of every count column except `source_file` and `rows_raw`. `rowSums(pick(...))` adds across columns, row by row; `colSums()` adds down each column.
</details>

<details><summary>Hint 2</summary>

`rowSums(pick(-c(source_file, rows_raw)))` inside `mutate()` gives the problems per file. `which.max()` gives the position of the biggest value; `names()` gives names.
</details>

<details><summary>Hint 3: the full solution</summary>

```r
dq_log <- dq_log |>
  mutate(problems = rowSums(pick(-c(source_file, rows_raw))))

worst_file <- dq_log$source_file[which.max(dq_log$problems)]

problem_totals <- colSums(select(dq_log, -c(source_file, rows_raw, problems)))

most_common <- names(which.max(problem_totals))
```
</details>

## Stretch (optional)
Which problem is rarest (`age_impossible`, with 8)? Does the answer surprise you? Why does a log like this help a team?
