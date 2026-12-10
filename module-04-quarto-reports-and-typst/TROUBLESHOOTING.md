# Module 4 troubleshooting

| Problem | Likely cause | Fix |
|---|---|---|
| `quarto: command not found` | Quarto is not installed or not on the PATH | Install from quarto.org, restart RStudio, check `quarto --version` |
| `Quarto version 1.x is too old` | Typst needs Quarto 1.4 or later | Update Quarto |
| Render stops: `cannot open file ...` | A wrong path in the setup chunk | Render from the project (open the `.Rproj`), check the file exists |
| `object 'x' not found` | The chunk that makes `x` failed or comes later | Read the first error in the render output; chunks run top to bottom |
| `could not find function "read_csv"` or `"count_pct"` | `R/epi_functions.R` is missing | Copy it from `module-03-epi-analysis/lesson-07-.../code/end/R/` |
| `could not find function "kable"` | `knitr` not loaded | Add `library(knitr)` to the setup chunk |
| `could not find function "kpi_row"` | `R/report_helpers.R` missing or not sourced | Copy it from lesson 4.6 `code/end/R/` and add `source(here("R", "report_helpers.R"))` |
| `file not found: logo.png` | The logo is not in `reports/` | Copy `assets/logo.png` to `reports/logo.png` |
| `@fig-curve` shows as text | The label does not start with `fig-` or the chunk has no `fig-cap` | Fix the label; render again |
| Bullets show as one line | Missing `#| results: asis` | Add it to the chunk |
| The KPI row shows Typst code | Missing `#| results: asis` | Add it |
| `unexpected argument` in the .typ | An argument too new for Typst 0.11 | Remove it, or use a simpler form |
| Page 1 is blank | A `set page(...)` placed after content | Put every `set page` above the content (see lesson 4.5) |
| A heading alone at the bottom of a page | Typst 0.11 cannot keep a heading with the next paragraph | Add `{{< pagebreak >}}` before the heading |
| An empty page | Two page breaks in a row | Remove one |
| Font warning in the render | Calibri/Arial not installed | Harmless: Typst uses the next font in the list |
| `$title$` appears in the PDF | `typst-show.typ` is not in `template-partials:` | Add it under `format: typst:` |
| The PDF did not change | You rendered another file, or the PDF is open and locked | Close the PDF viewer, render `reports/sitrep.qmd` |
| The check script says `not yet` on the first line | The report does not render | Render it yourself and read the error |

## Still stuck?
1. Render in the Terminal: `quarto render reports/sitrep.qmd`. The last lines say what failed.
2. Compare your file with the `code/end/` snapshot of the lesson.
3. Make the problem smaller: delete chunks until it renders, then add them back one by one.
