# Exercise 2.3: all weeks in one run
**Time:** 25 minutes · **File:** `starter.R`

## What to do
Read and clean all the weeks, using your helper functions:
1. `files`: the paths of all the raw files
2. `raw_weeks`: a list with one raw table per file
3. `rows_per_file`: a **named** vector with the raw rows of each file
4. `linelist`: all weeks combined and cleaned

## How to run it
Copy `starter.R` into your project's `scripts/` folder, fill in the TODOs, and run the whole file. If you did not follow the lessons, first copy the files in this lesson's `code/end/` folder into your project.

## What you should see
```
  ✔ 12 raw files were found
  ✔ there are 861 raw rows in total
  ✔ the biggest file is linelist_2026-W42.csv (107 rows)
  ✔ 847 clean cases remain after cleaning and removing duplicates
  ✔ cases per state: Borno 276, Enugu 184, Kano 116, Lagos 140, Niger 86, Rivers 45

All 5 checks passed. Well done!
```

## Hints
<details><summary>Hint 1</summary>

`list.files(path, pattern = "^linelist_.*[.]csv$", full.names = TRUE)` finds the files. `map(files, read_raw_week)` reads them all. `list_rbind()` stacks a list of tables into one.
</details>

<details><summary>Hint 2</summary>

For `rows_per_file`, use `map_int(raw_weeks, nrow)` and then name it: `names(rows_per_file) <- basename(files)`.
</details>

<details><summary>Hint 3: the full solution</summary>

```r
files <- list.files(here("data", "raw"), pattern = "^linelist_.*[.]csv$", full.names = TRUE)
raw_weeks <- map(files, read_raw_week)
rows_per_file <- map_int(raw_weeks, nrow)
names(rows_per_file) <- basename(files)
linelist <- raw_weeks |> list_rbind() |> clean_linelist()
```
</details>

## Stretch (optional)
Which state has the most cases in W42 alone? Which week has the fewest raw rows?
