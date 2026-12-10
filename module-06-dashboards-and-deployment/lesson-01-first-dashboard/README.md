# Lesson 6.1: Your first dashboard
**Video length:** about 11 minutes · **Practice:** 20 minutes · **Quiz:** 5 questions

## In this lesson
- Make a file `site/index.qmd` with `format: dashboard`
- Read the clean data from the file one folder up (`../`)
- Show the main numbers in value boxes
- Add a chart in a second row, and set the height of a row

## Step files (`code/`)
Each step folder holds the files of your project at that point (`site/`, `R/`, `scripts/`). Copy one into your project folder to catch up. Before lesson 6.1, copy the Module 5 end files into your project (`module-05-parameterized-reporting/lesson-07-one-command/code/end/`), and `R/epi_functions.R` from Module 3.

| Folder | What it adds | Check result |
|---|---|---|
| `step-01-a-dashboard-file/` | `format: dashboard`, a setup chunk, and a row with one value box | a page with one box: Cases 847 |
| `step-02-more-boxes/` | value boxes for Deaths, Case fatality rate and Peak week | four boxes in one row |
| `step-03-a-chart/` | a second row with the epi curve; the box row gets `{height=20%}` | boxes on top, the chart below |

## The code you write
`````
---
title: "Outbreak dashboard"
format: dashboard
---

```{r}
#| label: setup
#| include: false
source("../R/epi_functions.R")          # this file is in site/, so the project is "../"
linelist <- read_csv("../data/clean/linelist_clean.csv", show_col_types = FALSE)
```

## Row {height=20%}

```{r}
#| content: valuebox
#| title: "Cases"
list(icon = "people", color = "primary", value = nrow(linelist))
```

## Row

```{r}
#| title: "Cases per week"
epi_curve(linelist)
```
`````

## The ideas
| Idea | Meaning |
|---|---|
| dashboard | A web page made of boxes (cards) that you read at a glance. The same data as the report, laid out for the screen |
| `format: dashboard` | The one line in the YAML that turns a Quarto file into a dashboard |
| `## Row` | A level-2 heading starts a row. The cards that follow sit side by side in that row |
| card | Every chunk that makes a chart or a table becomes one card. `#| title:` is its title |
| value box | A big number with a title and an icon. A chunk with `#| content: valuebox` whose last line is `list(icon, color, value)` |
| `{height=20%}` | Sets how much of the page a row takes |
| `../` | The dashboard file is in `site/`, and its working folder is `site/`. The data is one folder up: `../data/...` |
| `here()` and `site/` | A folder with a `_quarto.yml` is a project of its own, and `here()` stops there. Use `../` paths inside `site/` |

## What you should see
An HTML page with four value boxes (Cases 847, Deaths 31, Case fatality rate 3.7%, Peak week 2026-W42) in a thin row at the top, and the epi curve in a large card below. It is a web page: it opens in a browser and the chart is an image.

## Common mistakes
| Problem | Fix |
|---|---|
| `cannot open the connection` in the setup chunk | The path is wrong. The file is in `site/`: write `"../R/epi_functions.R"`, not `here("R", ...)` |
| The value box shows the code | The chunk needs `#| content: valuebox`, and its last line must be `list(...)` |
| The boxes are huge, the chart is tiny | Give the box row `{height=20%}` |
| `could not find function "epi_curve"` | `R/epi_functions.R` from Module 3 is missing from your project |
| Everything is in one column | Each row needs a `## Row` heading; cards go side by side only inside the same row |

## Next
Lesson 6.2: lay the dashboard out, with tabs and pages.
