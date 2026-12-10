# Exercise 1.2: prove your workspace works
**Time:** 15 minutes · **File:** `starter.R` (copy it into your project's `scripts/` folder and open it)

## What to do
Fill in the three TODOs, then run the whole file. You will see ticks and crosses.

1. Store your project root folder in `root`.
2. Count the raw data files and store the number in `n_files`.
3. Create a new folder called `notes` inside your project.

## What you should see
```
  ✔ root is a folder that contains the .here file
  ✔ you found 12 raw data files
  ✔ the notes folder exists

All 3 checks passed. Well done!
```

## Hints (try for 10 minutes before you open these)
<details><summary>Hint 1: for TODO 1</summary>

The function you want is `here()`, with nothing inside the brackets. Assign it: `root <- here()`.
</details>

<details><summary>Hint 2: for TODO 2</summary>

`list.files()` lists the files in a folder. Give it the folder (`here("data", "raw")`) and a pattern (`pattern = "csv$"`). Then use `length()` to count them.
</details>

<details><summary>Hint 3: the full solution</summary>

```r
root    <- here()
n_files <- length(list.files(here("data", "raw"), pattern = "csv$"))
dir.create(here("notes"))
```
(Also in `solution.R`.)
</details>

## If you see a cross
- **"you found 12 raw data files" is crossed:** your working folder is wrong. Check that the top of your editor shows the project-template project (RStudio: top right).
- **"the notes folder exists" is crossed:** did you run the `dir.create()` line? Run the whole file again.
