# Module 3 troubleshooting
| Symptom | Likely cause | Fix |
|---|---|---|
| `there is no package called 'ggplot2'` | Not installed yet | `install.packages(c("ggplot2", "tidyr", "purrr"))` |
| `could not find function "count_pct"` | You did not `source()` the functions file | `source(here("R", "epi_functions.R"))` (again after every edit) |
| `Cases:` prints 0 or the file is not found | Wrong working folder | Open the project (`.Rproj`); check `here()` |
| No plot appears | Running with `Rscript`: the plot goes to `Rplots.pdf` | Use `ggsave()`, or run in RStudio / Positron |
| `cannot open file ... output/figures` | The folder does not exist | `dir.create(here("output", "figures"), recursive = TRUE, showWarnings = FALSE)` |
| Overlapping week labels | Too many weeks | `theme(axis.text.x = element_text(angle = 45, hjust = 1))` |
| A state has `NA` population | Names do not match the population table | `setdiff(df$state, population$state)` |
| `stopifnot` says every state must have a population | Same as above | Fix the spelling at the source |
| `binom.test` error for 0 cases | A group with no cases | Check the group size before calling `cfr_ci()` |
| `unnest_wider` error | `ci` is not a list | `mutate(ci = map2(deaths, cases, cfr_ci))` |
| Age group `NA` | Missing age | `sum(is.na(df$age))`; decide how to report them |
| `sprintf` error with `%d` | A decimal number was given | Use `%.1f` for decimals |
| Percent sign missing in a sentence | `%` must be written `%%` | `sprintf("%.1f%%", x)` |
| Warnings "package built under R 4.4.3" | Harmless | Ignore, or update R |
