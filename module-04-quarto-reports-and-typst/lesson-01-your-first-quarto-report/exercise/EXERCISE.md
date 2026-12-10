# Exercise 4.1: a short report of your own
**Time:** 25 minutes · **Files:** `starter.qmd`, `check.R`

## What to do
Open `exercise.qmd` (the starter). The setup chunk is ready. Add a section about **sex**:
1. a heading `# Sex and status`
2. a chunk that shows the table `count_pct(linelist, sex)`, with the code hidden
3. one sentence of your own text below it

## How to run it
1. Copy `starter.qmd` to `reports/exercise.qmd` in your project and `check.R` to `scripts/check-exercise.R`.
2. Do the TODOs in `exercise.qmd`. Press **Render** to look at your PDF.
3. Run `check-exercise.R`: it renders your report and ticks what it finds.

If you did not follow the lessons, first copy the files in this lesson's `code/end/` folder into your project (and `R/epi_functions.R` from Module 3).

## What you should see
```
  ✔ the report renders to a PDF without errors
  ✔ the report has a section called Sex and status
  ✔ the table is in the report (Female, 448 cases)
  ✔ the code is hidden (echo: false)
  ✔ you wrote a sentence of your own after the table

All 5 checks passed. Well done!
```

## Hints
<details><summary>Hint 1</summary>

A heading is a line that starts with `# `. A chunk starts with ```` ```{r} ```` and ends with ```` ``` ````. Look at the chunk in `code/step-02-first-chunk/`.
</details>

<details><summary>Hint 2</summary>

The code is hidden because the YAML header says `echo: false`. You do not need to add anything for that.
</details>

<details><summary>Hint 3: the full solution</summary>

````
# Sex and status

```{r}
count_pct(linelist, sex)
```

More women than men were reported.
````
</details>

## Stretch (optional)
Add a second chunk below it for the case status (`count_pct(linelist, status)`). What does the PDF look like?
