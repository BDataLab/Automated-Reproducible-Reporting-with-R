# Lesson 3.8: Module 3 project
**Video length:** about 6 minutes (the brief and a walk-through) · **Project:** 60 to 90 minutes · **Quiz:** 5 questions

## In this lesson
- See what you built in Module 3: an analysis that turns the clean line list into figures, tables and sentences
- Understand the brief: add the **top LGAs**, a table, a chart and a sixth key message
- Run `check-project.R` and aim for all ticks
- Commit, push and write your reflection

## Files
| File | What it is |
|---|---|
| `project/PROJECT.md` | The brief, steps, checklist, marking guide |
| `project/check-project.R` | Copy to `scripts/` and run when you are done (13 checks) |
| `project/solution/` | The model solution (`R/epi_functions.R` and `scripts/03-analysis.R`). Open it **after** you try |

## What the analysis does now
```
 data/clean/linelist_clean.csv + data/reference/population.csv
   -> count_pct()           time, place, person
   -> epi_curve()           figures/epi_curve*.png
   -> incidence_table()     cases per 100,000
   -> cfr_table()           CFR with 95% confidence intervals
   -> age_sex_table()       figures/age_sex_pyramid.png
   -> weekly_trend(), flag_rising(), latest_week_signal()
   -> key_messages()        output/key_messages.txt
   -> output/tables/*.csv   for the report (Module 4)
```

## Reflection prompts
1. Which finding surprised you most?
2. What would you not claim from this data?
3. Where could a number mislead a manager?

## Next
Module 4: Quarto reports and Typst templates, where these figures, tables and sentences go into a report.
