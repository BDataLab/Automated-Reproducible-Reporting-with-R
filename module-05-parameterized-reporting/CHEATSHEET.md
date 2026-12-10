# Module 5 cheatsheet

## Parameters in the report
```
---
title: "Weekly Situation Report"
params:
  state: "All"
  week_to: "2026-W46"
  top_n: 5
format: typst
---
```
| In the report | Meaning |
|---|---|
| `` `r params$state` `` | the value, inside a sentence |
| `params$week_to` | the value, inside a chunk |
| `is_all <- params$state == "All"` | a flag, made once |
| `#| eval: !expr is_all` | run this chunk only for the whole country |
| `#| eval: !expr isFALSE(is_all)` | run this chunk only for one state |
| `stop("Unknown state '", params$state, "'", call. = FALSE)` | stop with a clear message |

## A table that may be skipped
````
```{r}
#| results: asis
#| eval: !expr isFALSE(is_all)
kable(top_lgas, format = "pipe", caption = "The LGAs with the most cases. {#tbl-lga}")
```
````
Do not give a skipped chunk a `label: tbl-...`.

## Render with other values (Terminal)
```
quarto render reports/sitrep.qmd -P state:Borno
quarto render reports/sitrep.qmd -P state:Borno -P week_to:2026-W40
```

## Render from R
```r
library(quarto)
quarto_render(
  input          = here("reports", "sitrep.qmd"),
  execute_params = list(state = "Borno", week_to = "2026-W44"),
  metadata       = list(subtitle = "Borno: ..."),
  output_file    = "sitrep_2026-W44_Borno.pdf",     # a name, not a path
  quiet          = TRUE
)
file.rename(here("reports", file), here("output", "reports", file))
```

## Loops
| You write | You get |
|---|---|
| `walk(states, render_report)` | do it for each state, drop the results |
| `map(states, render_report) \|> list_rbind()` | one table, one row per state |
| `pmap(to_make, render_report)` | one call per row of `to_make`, columns as arguments |
| `tibble(state = states, week_to = week_to)` | the table of jobs |

## Safe and honest
```r
error <- tryCatch({ ...; NA_character_ }, error = function(e) conditionMessage(e))
status <- if (is.na(error)) "ok" else "FAILED"
write_csv(results, here("output", "reports", "manifest.csv"))
if (any(results$status != "ok")) quit(status = 1)
```

## One command
```
Rscript scripts/05-render-reports.R              # the last week in the data
Rscript scripts/05-render-reports.R 2026-W44     # as of that week
```
```r
args    <- commandArgs(trailingOnly = TRUE)
week_to <- if (length(args) >= 1) args[1] else max(linelist$epi_week)
```
