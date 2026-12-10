# Lesson 4.1: Your first Quarto report
**Video length:** about 12 minutes · **Practice:** 25 minutes · **Quiz:** 5 questions

## In this lesson
- Make a `.qmd` file: a YAML header, text and an R chunk
- Render it to a PDF with Typst, with the Render button or `quarto render`
- Show a table from R inside the report
- Hide the code with `execute: echo: false`

## Step files (`code/`)
Each step folder is the whole project at that point. Copy one into your project folder to catch up. Render `reports/sitrep.qmd` to see the result.

| Folder | What it adds | Check result |
|---|---|---|
| `step-01-text/` | a title and some text, no code yet | a one-page PDF |
| `step-02-first-chunk/` | a setup chunk and a table chunk | the PDF shows the code and the table |
| `step-03-hide-the-code/` | `execute: echo: false` and `include: false` | the PDF shows the table only |

## The code you write
`````
---
title: "Weekly Situation Report"
format: typst
execute:
  echo: false
---

```{r}
#| label: setup
#| include: false
library(here)
source(here("R", "epi_functions.R"))
linelist <- read_csv(here("data", "clean", "linelist_clean.csv"), show_col_types = FALSE)
```

# Place

```{r}
count_pct(linelist, state) |> arrange(desc(cases))
```
`````

## The ideas
| Idea | Meaning |
|---|---|
| Quarto | A tool that turns a text file with code and writing into a finished document |
| `.qmd` file | The source: plain text. The PDF is made from it, and can be made again at any time |
| YAML header | The block between two `---` lines at the top: title, format, options |
| chunk | R code between ```` ```{r} ```` and ```` ``` ````. Quarto runs it and puts the result in the report |
| `#|` options | Settings for one chunk, written on its first lines: `label`, `include`, `echo` |
| Render | Run all the code and build the PDF |

## What the report shows
A one-page report with the heading **Summary**, a heading **Place**, and a table of the six states with Borno on top (276 cases).

## Common mistakes
| Problem | Fix |
|---|---|
| `quarto` is not recognised | Install Quarto 1.4 or later from quarto.org and restart RStudio. Check with `quarto --version` in the Terminal |
| `object 'linelist' not found` | The setup chunk did not run, or the file path is wrong. Render from the project (open the `.Rproj` file) so `here()` finds the folder |
| `could not find function "read_csv"` | `epi_functions.R` loads the tidyverse packages. Check the `source(...)` line and that the file exists in `R/` |
| The PDF shows the R code | Add `execute:` and `echo: false` to the YAML header |

## Next
Lesson 4.2: put numbers into the text so they cannot be mistyped.
