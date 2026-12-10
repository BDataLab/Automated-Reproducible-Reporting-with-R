# Module 6 cheatsheet

## A dashboard
````
---
title: "Outbreak dashboard"
format: dashboard
params:
  week_to: "2026-W46"
---

# Overview                      <- a page

## Row {height=20%}             <- a row

```{r}
#| content: valuebox
#| title: "Cases"
list(icon = "people", color = "primary", value = nrow(linelist))
```

## Row

```{r}
#| title: "Cases per week"     <- a card
epi_curve(linelist)
```
````
| You write | You get |
|---|---|
| `# Name` | a page |
| `## Row` | a row of cards side by side |
| `### Column` | a stack of cards inside a row |
| `{.tabset}` after a row or column | its cards become tabs |
| `{height=20%}` / `{width=40%}` | how much room it takes |
| `#| title: "..."` | the title of a card (the name of a tab) |
| `#| content: valuebox` | a big number: last line `list(icon, color, value)` |
| `knitr::kable(format = "html")` | a table for the web |

Colors: `primary`, `secondary`, `success`, `info`, `warning`, `danger`. Icons: <https://icons.getbootstrap.com>

## One tab per item (a loop)
````
```{r}
#| results: asis
for (st in states) {
  cat("### ", st, "\n\n", sep = "")
  print(epi_curve(filter(linelist, state == st)))
  cat("\n\n")
}
```
````

## Paths inside `site/`
```r
source("../R/epi_functions.R")
read_csv("../data/clean/linelist_clean.csv")
```

## A website: `site/_quarto.yml`
```
project:
  type: website
  output-dir: ../docs

website:
  title: "Outbreak dashboard"
  page-footer: "SIMULATED DATA for training"
  navbar:
    left:
      - href: index.qmd
        text: Dashboard
      - href: reports.qmd
        text: Reports
```
| Command | Use |
|---|---|
| `quarto render site` | build every page into `docs/` |
| `quarto render site -P week_to:2026-W40` | the dashboard as of an earlier week |
| `quarto render site/index.qmd` | one page only (no project settings) |

## Publish
| Where | How |
|---|---|
| GitHub Pages | Push the project. Settings, Pages, branch `main`, folder `/docs`. Keep `docs/.nojekyll` |
| Netlify Drop | Drag the `docs/` folder onto <https://app.netlify.com/drop> |

## One command
```
Rscript scripts/06-build-site.R              # the last week in the data
Rscript scripts/06-build-site.R 2026-W44     # as of that week
```
Exit status 0 = fine, 1 = a broken link.

## Helpers (`R/site_helpers.R`)
| Function | Does |
|---|---|
| `copy_reports()` | copies the PDFs of `output/reports/` into `site/reports/` |
| `reports_table(manifest)` | Markdown table of links, one row per report that worked |
| `write_nojekyll()` | creates `docs/.nojekyll` |
| `check_links()` | one row per broken link in `docs/` |
