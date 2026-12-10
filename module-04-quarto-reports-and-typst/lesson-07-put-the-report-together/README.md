# Lesson 4.7: Put the report together
**Video length:** about 13 minutes · **Practice:** 20 minutes · **Quiz:** 5 questions

## In this lesson
- Control pages with `{{< pagebreak >}}`
- Write alert text that changes with the data
- Add the signal table
- Add an appendix with the data warning and the method

## Step files (`code/`)
Each step folder is the whole project at that point. Copy one into your project folder to catch up. Render `reports/sitrep.qmd` to see the result.

| Folder | What it adds | Check result |
|---|---|---|
| `step-01-page-breaks/` | page breaks before three headings | one theme per page |
| `step-02-alert-text/` | text that says "Niger" or "no state" from the data | the Trend sentence |
| `step-03-signal-table/` | `tbl-signal` | the table with the YES for Niger |
| `step-04-appendix/` | a final page: simulated-data warning and method | a 5-page PDF |

## The code you write
`````
{{< pagebreak >}}

# Trend

```{r}
#| label: alert-values
#| include: false
signal  <- latest_week_signal(linelist)
flagged <- signal$state[signal$signal]
```

In the latest week (`r last_week`), `r if (length(flagged) == 0) "no state" else paste(flagged, collapse = " and ")` reported more than 1.5 times its recent average.
`````

## The ideas
| Idea | Meaning |
|---|---|
| `{{< pagebreak >}}` | A Quarto shortcode: start a new page here |
| orphan heading | A heading alone at the bottom of a page. Typst 0.11 cannot keep a heading with its next paragraph, so we place page breaks ourselves |
| conditional text | `` `r if (...) "no state" else ...` `` changes the sentence when the data change |
| appendix | A last page for the warning and the method: what the reader must know to trust the numbers |
| the whole report | One file, one Render: 5 pages, every number from the data |

## What the report shows
A 5-page PDF: page 1 summary, KPI boxes, key messages and the epi curve; page 2 place; page 3 severity and people; page 4 trend and signal table (Niger YES, 28 against an average of 13); page 5 the simulated-data warning and the method.

## Common mistakes
| Problem | Fix |
|---|---|
| A heading sits alone at the bottom of a page | Add `{{< pagebreak >}}` before it (Typst 0.11 cannot keep it with the next paragraph) |
| An empty page appears | Two page breaks in a row, or a page break just before the end of a full page. Remove one |
| The alert text says `no state` when Niger should show | The sentence reads `flagged`. Check `latest_week_signal()` is called on the right data frame |
| The report is 6 pages | A figure is too tall. Lower `fig-height` |

## Next
Lesson 4.8: the module project.
