# Exercise 2.2: write your own reading functions
**Time:** 20 minutes · **File:** `starter.R`

## What to do
Write the two small helpers that every later lesson uses:
1. `week_file(week)`: the path of the raw file for a week such as `"2026-W36"`
2. `read_raw_week(path)`: reads one raw file as text and adds a `source_file` column

Check yourself by printing `week_file("2026-W36")` and `read_raw_week(week_file("2026-W36"))`.

## How to run it
Copy `starter.R` into your project's `scripts/` folder, fill in the TODOs, and run the whole file. If you did not follow the lessons, first copy the files in this lesson's `code/end/` folder into your project.

## What you should see
```
  ✔ week_file() gives an existing path ending in data/raw/linelist_2026-W36.csv
  ✔ W36 has 35 rows and 10 columns
  ✔ the first column is source_file
  ✔ every column is text

All 4 checks passed. Well done!
```

## Hints
<details><summary>Hint 1</summary>

Build the path with `here("data", "raw", ...)`. File names look like `linelist_2026-W36.csv`, so you need `paste0("linelist_", week, ".csv")`.
</details>

<details><summary>Hint 2</summary>

For the reader, use `read_csv(path, col_types = cols(.default = col_character()))`, then `mutate(source_file = basename(path), .before = 1)`.
</details>

<details><summary>Hint 3: the full solution</summary>

```r
week_file <- function(week) {
  here("data", "raw", paste0("linelist_", week, ".csv"))
}

read_raw_week <- function(path) {
  read_csv(path, col_types = cols(.default = col_character())) |>
    mutate(source_file = basename(path), .before = 1)
}
```
</details>

## Stretch (optional)
Make `week_file()` stop with a clear message if the file does not exist (`if (!file.exists(p)) stop(...)`). Try `week_file("2026-W99")`.
