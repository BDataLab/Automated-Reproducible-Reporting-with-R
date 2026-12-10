# Exercise 4.3: a figure with a caption and a reference
**Time:** 25 minutes · **Files:** `starter.qmd`, `check.R`

## What to do
Add the age-sex pyramid to the report:
1. a chunk with the label `fig-pyramid`, the caption `Cases by age group and sex.` and the chart `age_sex_pyramid(linelist)`
2. a sentence in the text that refers to it with `@fig-pyramid`

## How to run it
1. Copy `starter.qmd` to `reports/exercise.qmd` in your project and `check.R` to `scripts/check-exercise.R`.
2. Do the TODOs in `exercise.qmd`. Press **Render** to look at your PDF.
3. Run `check-exercise.R`: it renders your report and ticks what it finds.

If you did not follow the lessons, first copy the files in this lesson's `code/end/` folder into your project (and `R/epi_functions.R` from Module 3).

## What you should see
```
  ✔ the report renders to a PDF without errors
  ✔ the figure has the label fig-pyramid
  ✔ the caption is 'Cases by age group and sex.'
  ✔ the text refers to the figure with @fig-pyramid

All 4 checks passed. Well done!
```

## Hints
<details><summary>Hint 1</summary>

A figure chunk needs two options: `#| label: fig-pyramid` (it must start with `fig-`) and `#| fig-cap: "..."`.
</details>

<details><summary>Hint 2</summary>

Write `@fig-pyramid` in a sentence. Quarto replaces it with `Figure 1` and makes it a link.
</details>

<details><summary>Hint 3: the full solution</summary>

````
Most cases are adults aged 15 to 44, as @fig-pyramid shows.

```{r}
#| label: fig-pyramid
#| fig-cap: "Cases by age group and sex."
age_sex_pyramid(linelist)
```
````
</details>

## Stretch (optional)
Add `#| fig-alt:` text that describes the chart for a reader who cannot see it.
