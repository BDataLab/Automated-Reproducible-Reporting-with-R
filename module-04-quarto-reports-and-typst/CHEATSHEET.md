# Module 4 cheatsheet

## The file
```
---
title: "Weekly Situation Report"
org: "Business Data Laboratory"
format:
  typst:
    template-partials:
      - typst-template.typ
      - typst-show.typ
    fig-format: png
    fig-dpi: 200
execute:
  echo: false
  warning: false
  message: false
---
```
Render: the **Render** button, or in the Terminal: `quarto render reports/sitrep.qmd`

## Chunks
````
```{r}
#| label: setup
#| include: false
```
````
| Option | Effect |
|---|---|
| `#| include: false` | run, show nothing |
| `#| echo: false` | hide the code, show the result |
| `#| results: asis` | print as report text or raw Typst |
| `#| label: fig-curve` / `tbl-state` | name a figure or table |
| `#| fig-cap:` / `#| tbl-cap:` | the caption |
| `#| fig-alt:` | the description for non-visual readers |
| `#| fig-width: 7` `#| fig-height: 2.8` | size in inches |

## In the text
| You write | You get |
|---|---|
| `` `r total` `` | the value of `total` |
| `` `r round(x, 1)` `` | a rounded value |
| `@fig-curve` | "Figure 1" with a link |
| `@tbl-state` | "Table 1" with a link |
| `**bold**` | **bold** |
| `{{< pagebreak >}}` | a new page |
| `::: {.callout-note title="Key messages"}` ... `:::` | a shaded box |
| `::: {.callout-warning title="..."}` | a warning box |

## Tables
```r
kable(df, col.names = c("State", "Cases", "% of all cases"), align = "lrr")
```
Needs `library(knitr)`.

## Raw Typst
````
```{r}
#| results: asis
cat(kpi_row(values = c(total, deaths), labels = c("Cases", "Deaths")))
```
````

## Typst template
| In `typst-template.typ` | Meaning |
|---|---|
| `#let brand = rgb("#034E54")` | a colour |
| `#let sitrep(title: "", doc) = { ... doc }` | the layout function |
| `set page(paper: "a4", margin: ...)` | page setup, **before** the content |
| `set text(font: (...), size: 10pt)` | default text |
| `show heading.where(level: 1): it => ...` | restyle first-level headings |
| `footer: context [ ... #counter(page).display() ... ]` | page numbers |

| In `typst-show.typ` | Meaning |
|---|---|
| `#show: doc => sitrep(...)` | call the layout |
| `$if(title)$ title: "$title$", $endif$` | pass a YAML value |

## Check what Quarto made
`quarto render reports/sitrep.qmd -M keep-typ:true` keeps `reports/sitrep.typ`, the Typst code made from your report.
