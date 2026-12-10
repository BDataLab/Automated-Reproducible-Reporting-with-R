# Lesson 2.8: Module 2 project
**Video length:** about 6 minutes (the brief and a walk-through) · **Project:** 60 to 90 minutes · **Quiz:** 5 questions

## In this lesson
- See what you built in Module 2, from one script to a pipeline that reads 13 files
- Understand the brief: add one more column to the log and one more check to the guard
- Run `check-project.R` and aim for all ticks
- Commit, push and write your reflection

## Files
| File | What it is |
|---|---|
| `project/PROJECT.md` | The brief, steps, checklist, marking guide |
| `project/check-project.R` | Copy to `scripts/` and run when you are done |
| `project/solution/` | The model solution (`R/clean_linelist.R` and `scripts/02-pipeline.R`). Open it **after** you try |

## What the pipeline does now
```
 data/raw/*.csv (13 files)
   -> read_raw_week()          one table per file
   -> list_rbind()             one big table
   -> clean_linelist()         fix states, sex, dates, ages, duplicates
   -> quality_log()            what was wrong, per file  -> output/data_quality_log.csv
   -> split_bad_rows()         impossible rows aside     -> output/rejected_rows.csv
   -> validate_linelist()      stop if anything is wrong
   -> summarise                -> output/weekly_summary.csv, output/linelist_clean.csv
```

## Reflection prompts
1. Which function was hardest to write, and why?
2. What did week 47 teach you about checks?
3. Where would a mistake in this pipeline cost the most?

## Next
Module 3: dashboards and charts from the clean data.
