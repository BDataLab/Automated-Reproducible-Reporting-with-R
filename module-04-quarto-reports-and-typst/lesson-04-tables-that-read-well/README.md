# Lesson 4.4: Tables that read well
**Video length:** about 12 minutes · **Practice:** 25 minutes · **Quiz:** 5 questions

## In this lesson
- Show a table with `kable()`
- Rename the columns and align the numbers
- Give it a label (`tbl-`), a caption and a reference
- Combine two tables into one that a manager can read

## Step files (`code/`)
Each step folder is the whole project at that point. Copy one into your project folder to catch up. Render `reports/sitrep.qmd` to see the result.

| Folder | What it adds | Check result |
|---|---|---|
| `step-01-first-table/` | `kable()` for cases by state | a plain table |
| `step-02-nice-names/` | `col.names` and `align` | clear headings, numbers on the right |
| `step-03-cross-reference/` | `tbl-state`, caption and `@tbl-state` | "Table 1" |
| `step-04-combined-table/` | incidence and CFR with its interval in one table | `tbl-rates` |

## The code you write
`````
```{r}
#| label: tbl-state
#| tbl-cap: "Cases by state."
kable(by_state,
      col.names = c("State", "Cases", "% of all cases"),
      align = "lrr")
```
`````

## The ideas
| Idea | Meaning |
|---|---|
| `kable()` | From `knitr`: turns a data frame into a report table |
| `col.names` | Readable headings instead of `incidence_per_100k` |
| `align = "lrr"` | One letter per column: left, right, right. Numbers read better on the right |
| label `tbl-...`, `tbl-cap` | Same idea as figures; `@tbl-state` becomes "Table 1" |
| `left_join()` + `sprintf()` | Join two tables, and write "3.7 (2.5 to 5.2)" as one text column |

## What the report shows
Tables 1 and 2 with captions. In Table 2, Borno has 276 cases, 6.6 per 100,000, and a CFR with its interval; Lagos shows 7.1 (3.5 to 12.7).

## Common mistakes
| Problem | Fix |
|---|---|
| `could not find function "kable"` | Add `library(knitr)` to the setup chunk |
| The table has ugly column names like `incidence_per_100k` | Use `col.names = c(...)` with one name per column |
| `@tbl-state` printed as text | The label must start with `tbl-` and the chunk needs `tbl-cap` |
| Error: `col.names` length differs | The vector of names must match the number of columns exactly |

## Next
Lesson 4.5: your first Typst template.
