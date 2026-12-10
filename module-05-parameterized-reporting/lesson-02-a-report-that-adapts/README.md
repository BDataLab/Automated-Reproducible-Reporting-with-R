# Lesson 5.2: A report that adapts
**Video length:** about 13 minutes · **Practice:** 25 minutes · **Quiz:** 5 questions

## In this lesson
- Make one flag, `is_all`, that says whether the report is about the whole country
- Skip chunks with `eval: !expr`
- Show an LGA table instead of the state tables when the report is about one state
- Write sentences that stay true for every parameter value

## Step files (`code/`)
Each step folder is the whole project at that point. Copy one into your project folder to catch up. In lessons 5.1 and 5.2 render `reports/sitrep.qmd`; from lesson 5.3 run `scripts/05-render-reports.R`.

| Folder | What it adds | Check result |
|---|---|---|
| `step-01-one-flag/` | `is_all`, and the state comparisons only for "All" | the report for "All" is unchanged |
| `step-02-the-lga-table/` | `top_lgas` and `tbl-lga` | a state report has an LGA table |
| `step-03-state-messages/` | `state_messages()` in `R/report_helpers.R` | five key messages about one state |
| `step-04-summary-and-signal/` | the opening sentence, KPIs, severity and alert text depend on the area | no sentence says something false for a state |

## The code you write
`````
is_all <- params$state == "All"

```{r}
#| results: asis
#| eval: !expr isFALSE(is_all)
kable(top_lgas, format = "pipe",
      caption = "The LGAs with the most cases. {#tbl-lga}",
      col.names = c("LGA", "Cases", "% of cases in the state"),
      align = "lrr")
```
`````

## The ideas
| Idea | Meaning |
|---|---|
| `is_all` | A TRUE/FALSE flag made once in the setup chunk, used everywhere |
| `eval: !expr ...` | A chunk option that decides whether the chunk runs: `#| eval: !expr is_all` |
| a table with an id | A chunk that may be skipped cannot carry a `label: tbl-...`: an empty labelled table stops Quarto. We print a pipe table with `{#tbl-lga}` at the end of its caption instead |
| `results: asis` | Print Markdown from code: the table, or a sentence |
| sentences built from data | A fixed sentence like "the number of cases has fallen" can become false. Build it from the numbers |
| `state_messages()` | The state version of the key messages: share of national cases, incidence against the country, CFR, peak, top LGA |

## What you should see
For "All" the report is the same as in Module 4. For Borno: KPI boxes (276 cases, 6 deaths, 2.2%, 32.6% share of national cases), five key messages about Borno, an LGA table with Maiduguri (117), Konduga, Jere and Bama, and no state comparison, no signal table.

## Common mistakes
| Problem | Fix |
|---|---|
| Quarto stops with `attempt to index a nil value (field 'content')` | A chunk with `label: tbl-...` produced no output. Do not label a table chunk that can be skipped: use the pipe table with `{#tbl-name}` |
| `object 'is_all' not found` | `is_all` is made in the setup chunk: check it runs before the chunk that uses it |
| The table text shows `|---|---|` | The chunk needs `#| results: asis` |
| A sentence is wrong for a state | It was typed, not built. Build it with `sprintf()` from the numbers |
| `@tbl-lga` shown as text in the All report | Only mention a table in the text when the table exists: print the sentence from the same `if (is_all)` |

## Next
Lesson 5.3: render the report from R.
