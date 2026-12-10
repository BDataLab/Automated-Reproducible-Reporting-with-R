# Exercise 6.2: A second tab
**Time:** 20 minutes · **Files:** `starter.qmd`, `check.R`

## What to do
Open `starter.qmd`: an epi curve, and one tab called **By state**. Add a second tab called **By sex** that shows the number and percent of cases for each sex.

## How to run it
Copy `starter.qmd` to `site/exercise.qmd` and `check.R` to `scripts/check-exercise.R`. Do the TODOs, press **Render** to look at your dashboard, then run `check-exercise.R`: it renders your page and ticks what it finds.

If you did not follow the lessons, first copy the files in this lesson's `code/end/` folder into your project (and the files from the earlier modules: `R/epi_functions.R` from Module 3, and the Module 5 end files).

## What you should see
```
A dashboard with the epi curve on the left, and on the right two tabs: By state and By sex.
The check ticks all five items.
```

## Hints
<details><summary>Hint 1</summary>

Each tab is one chunk in the `### Column {.tabset}` section. The `#| title:` of the chunk is the name of the tab.
</details>

<details><summary>Hint 2</summary>

Copy the chunk for "By state" and change the title and the data: `count_pct(linelist, sex)`. The column names become `"Sex", "Cases", "%"`.
</details>

<details><summary>Hint 3: the full solution</summary>

````
```{r}
#| title: "By sex"
count_pct(linelist, sex) |>
  knitr::kable(format = "html", col.names = c("Sex", "Cases", "%"))
```
````
The full file is in `solution.qmd`.
</details>

## Stretch (optional)
Add a third tab, **By age and sex**, with `age_sex_pyramid(linelist)`.
