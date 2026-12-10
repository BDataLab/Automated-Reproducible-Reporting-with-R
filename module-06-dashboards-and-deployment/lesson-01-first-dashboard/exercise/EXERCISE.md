# Exercise 6.1: Two more value boxes
**Time:** 20 minutes · **Files:** `starter.qmd`, `check.R`

## What to do
Open `starter.qmd`. The dashboard has one value box, `Cases`. Add two more: **States** (how many different states are in the data) and **Median age** (the median of the `age` column, ignoring missing values).

## How to run it
Copy `starter.qmd` to `site/exercise.qmd` and `check.R` to `scripts/check-exercise.R`. Do the TODOs, press **Render** to look at your dashboard, then run `check-exercise.R`: it renders your page and ticks what it finds.

If you did not follow the lessons, first copy the files in this lesson's `code/end/` folder into your project (and the files from the earlier modules: `R/epi_functions.R` from Module 3, and the Module 5 end files).

## What you should see
```
A dashboard with three boxes: Cases 847, States 6, and the median age.
The check ticks all four items.
```

## Hints
<details><summary>Hint 1</summary>

A value box is a chunk with `#| content: valuebox` and a `#| title:`. The last line of the chunk must be `list(icon = ..., color = ..., value = ...)`.
</details>

<details><summary>Hint 2</summary>

The number of different states: `n_distinct(linelist$state)`. The median age: `median(linelist$age, na.rm = TRUE)`. `na.rm = TRUE` ignores missing ages.
</details>

<details><summary>Hint 3: the full solution</summary>

````
```{r}
#| content: valuebox
#| title: "States"
list(icon = "geo-alt", color = "info", value = n_distinct(linelist$state))
```

```{r}
#| content: valuebox
#| title: "Median age"
list(icon = "person", color = "secondary", value = median(linelist$age, na.rm = TRUE))
```
````
The full file is in `solution.qmd`.
</details>

## Stretch (optional)
Change the `color` of each box (`primary`, `success`, `info`, `warning`, `danger`, `secondary`) and pick another `icon` from <https://icons.getbootstrap.com>.
