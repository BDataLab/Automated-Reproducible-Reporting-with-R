# Lesson 4.6: Brand the report
**Video length:** about 14 minutes · **Practice:** 25 minutes · **Quiz:** 5 questions

## In this lesson
- Make a title banner with the organisation, title, period and logo
- Add KPI boxes: big numbers with small labels
- Put the key messages in a coloured callout
- Keep every number from code, even in boxes

## Step files (`code/`)
Each step folder is the whole project at that point. Copy one into your project folder to catch up. Render `reports/sitrep.qmd` to see the result.

| Folder | What it adds | Check result |
|---|---|---|
| `step-01-banner/` | the banner block in the template | a teal title block |
| `step-02-logo/` | the logo in a white box (`reports/logo.png`) | logo at the right of the banner |
| `step-03-kpi-boxes/` | `kpi()` in the template and `kpi_row()` in `R/report_helpers.R` | four boxes: 847, 31, 3.7%, 2026-W42 |
| `step-04-callouts/` | the key messages in a Quarto callout | a shaded Key messages box |

## The code you write
`````
# R/report_helpers.R
kpi_row <- function(values, labels) {
  boxes <- paste0('kpi("', values, '", "', labels, '")', collapse = ", ")
  paste0("```{=typst}\n#grid(columns: (1fr,) * ", length(values), ", gutter: 8pt, ", boxes, ")\n```")
}

# in the report
```{r}
#| results: asis
cat(kpi_row(values = c(total, deaths), labels = c("Cases", "Deaths")))
```
`````

## The ideas
| Idea | Meaning |
|---|---|
| banner | A block at the top of the template: colour fill, white text, the title and the logo |
| raw Typst | ```` ```{=typst} ```` sends Typst code straight to the PDF, skipping Markdown |
| `kpi(value, label)` | A function in the template that draws one box |
| `kpi_row()` | An R function that builds the Typst for a row of boxes from two vectors |
| callout | `::: {.callout-note title="..."}` makes a shaded box with a title |
| `results: asis` | Needed so R prints raw Typst as report code, not as quoted text |

## What the report shows
A banner with the logo, four KPI boxes (847 Cases, 31 Deaths, 3.7% Case fatality rate, 2026-W42 Peak week), and the key messages in a callout titled Key messages.

## Common mistakes
| Problem | Fix |
|---|---|
| `file not found: logo.png` | Copy `assets/logo.png` into `reports/`. Typst looks for the image next to the template |
| The boxes show as code text | The chunk is missing `#| results: asis` |
| `kpi_row` not found | `source(here("R", "report_helpers.R"))` is missing from the setup chunk, or the file is not in `R/` |
| The callout title shows twice or not at all | Use `title="..."` inside the braces with `.callout-note` |

## Next
Lesson 4.7: put the report together and make it fit the page.
