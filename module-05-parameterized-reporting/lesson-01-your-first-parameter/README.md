# Lesson 5.1: Your first parameter
**Video length:** about 11 minutes · **Practice:** 20 minutes · **Quiz:** 5 questions

## In this lesson
- Add a `params:` block to the YAML header of the report
- Read a parameter in the report with `params$state`
- Filter the data with it, so the report is about one state
- Change it from the Terminal with `quarto render -P state:Borno`

## Step files (`code/`)
Each step folder is the whole project at that point. Copy one into your project folder to catch up. In lessons 5.1 and 5.2 render `reports/sitrep.qmd`; from lesson 5.3 run `scripts/05-render-reports.R`.

| Folder | What it adds | Check result |
|---|---|---|
| `step-01-params-block/` | `params:` with `state: "All"` and a line that shows it | the PDF says `Area: All` |
| `step-02-filter-the-data/` | `linelist` is filtered by `params$state` | the same PDF for "All" |
| `step-03-show-the-area/` | `area` and the scope line `Area ... Weeks ...` | `Area: All states · Weeks: 2026-W35 to 2026-W46` |

## The code you write
`````
---
title: "Weekly Situation Report"
params:
  state: "All"
format: typst
---

```{r}
#| label: setup
#| include: false
all_data <- read_csv(here("data", "clean", "linelist_clean.csv"), show_col_types = FALSE)

# the parameter chooses what the report is about
linelist <- if (params$state == "All") all_data else filter(all_data, state == params$state)
```

**Area:** `r params$state`
`````

## The ideas
| Idea | Meaning |
|---|---|
| parameter | A value you can change from outside the report, without editing the text: a state, a week, a number |
| `params:` block | Written in the YAML header: the name and the default value |
| `params$state` | How the code reads the value. It works in chunks and in inline code |
| default | The value used when you press Render. Here: "All" |
| `-P state:Borno` | Sets a parameter when you render from the Terminal: `quarto render reports/sitrep.qmd -P state:Borno` |
| one report, many uses | The same file makes the report for any state: no copying, no editing |

## What you should see
With the default, the report is the Module 4 report with one extra line under the Summary heading. Rendered with `-P state:Borno`, the line says Borno and the numbers change to Borno's 276 cases. (Some parts of the report still compare states: lesson 5.2 fixes that.)

## Common mistakes
| Problem | Fix |
|---|---|
| `object 'params' not found` | The YAML header has no `params:` block, or you are running a chunk by hand in the console. Render the whole report |
| The report ignores `-P state:Borno` | The parameter name in `-P` must match the YAML exactly, including capitals: `state`, not `State` |
| Everything is empty for a state | A typo in the state name gives no cases. The state must match the data, for example `Borno`. Lesson 5.6 teaches how to check it |
| `-P` does nothing in RStudio's Render button | The button uses the defaults. Change the default in the YAML, or render from the Terminal |

## Next
Lesson 5.2: make the report adapt, because a report about one state should not compare states.
