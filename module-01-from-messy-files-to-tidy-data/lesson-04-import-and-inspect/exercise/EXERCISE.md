# Exercise 1.4: import a different week
**Time:** 20 minutes · **File:** `starter.R`

## What to do
Week 2026-W36 is a small file. Import it the same way as W40, then answer three questions.

1. Read `data/raw/linelist_2026-W36.csv` as text and store it in `w36`.
2. How many rows and columns does it have? (`n_rows`, `n_cols`)
3. What are the names of the **first three** columns? (`first_cols`)

## What you should see
```
  ✔ w36 is a table (data frame)
  ✔ every column is text
  ✔ 35 rows
  ✔ 9 columns
  ✔ the first three column names are right

All 5 checks passed. Well done!
```

## Hints
<details><summary>Hint 1</summary>

Open `code/step-02-import.R`. You can copy the `read_csv()` call. Only the file name changes.
</details>

<details><summary>Hint 2</summary>

`nrow(w36)` counts rows and `ncol(w36)` counts columns. `names(w36)` gives all the column names as a vector, and `[1:3]` takes the first three.
</details>

<details><summary>Hint 3: the full solution</summary>

```r
w36 <- read_csv(here("data", "raw", "linelist_2026-W36.csv"),
                col_types = cols(.default = col_character()))
n_rows <- nrow(w36)
n_cols <- ncol(w36)
first_cols <- names(w36)[1:3]
```
</details>

## Stretch (optional)
Import all of the weeks you can find and print how many rows each has. (You will do this properly with a loop in Module 2.)
