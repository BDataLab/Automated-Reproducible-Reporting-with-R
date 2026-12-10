# Module 2 project: one command, thirteen weeks
**Time:** 60 to 90 minutes · **Check file:** `check-project.R` · **Model solution:** `solution/` (open after you try)

## The brief
A new week has arrived. Your manager says: "Run the pipeline on everything we have, tell me what was wrong with the data, and make sure bad data can never slip into a report."

You will finish the pipeline from lessons 2.1 to 2.7 and make it stronger.

## Before you start
1. Your project must contain `R/clean_linelist.R` and `scripts/02-pipeline.R` as they were at the end of lesson 2.7. If you did not follow along, copy them from `lesson-07-when-the-data-surprises-you/code/end/`.
2. Week 47 must be in `data/raw/` (copy `lesson-07-when-the-data-surprises-you/data/linelist_2026-W47.csv` there).

## Steps
1. Run `scripts/02-pipeline.R` from top to bottom. It should finish with `Pipeline done: 898 clean cases in 13 weeks`.
2. **Add a column to the quality log.** In `quality_log()`, add `lga_blank`: the number of rows whose `lga` is blank or missing.
3. **Add a new check to the guard.** In `validate_linelist()`, add a problem that is reported when any `epi_week` is missing or does not look like `2026-W40`.
4. Run the pipeline again. Open `output/data_quality_log.csv`: it must have 13 rows and your new column.
5. Copy `check-project.R` into `scripts/` and run it. Aim for all ticks.
6. **Commit and push** with a clear message (for example `Add lga_blank to the quality log and an epi_week check`).
7. Write a **reflection** (5 to 8 sentences) in `notes/module-2-reflection.md`:
   - Which function gave you the most trouble, and why?
   - Week 47 had problems you had not seen before. How did your pipeline react, and was that right?
   - Where is it better to stop the pipeline, and where is it better to set rows aside?
   - How long would these 13 weeks take in the old way (Excel and copy-paste), compared with one run?

## What you should see
```
The cleaned line list
  ✔ output/linelist_clean.csv exists
  ✔ 898 clean cases in 13 weeks (the 12 key weeks plus week 47)
  ✔ every case_id appears once
  ✔ the 12 key weeks have the same cases as the answer key
...
All 11 checks passed. Well done!
```

## Checklist
- [ ] The pipeline runs from top to bottom with no errors
- [ ] `lga_blank` is in the quality log and `epi_week` is checked in `validate_linelist()`
- [ ] `check-project.R` shows all ticks
- [ ] `notes/module-2-reflection.md` is written
- [ ] The work is committed and pushed to GitHub
- [ ] No real patient data anywhere in the repository (the data here are simulated)

## Hints
<details><summary>Hint for step 2</summary>

Look at the line for `status_blank`. Copy it, change `status` to `lga`, and remember the comma at the end of the line before it.
</details>

<details><summary>Hint for step 3</summary>

`validate_linelist()` builds a list of `problems`. Add one more `if (...) "message"` item, like the others. Exercise 2.5 shows the test: `str_detect(df$epi_week, "^[0-9]{4}-W[0-9]{2}$")`.
</details>

<details><summary>If a tick is missing</summary>

Run the pipeline again after **Session → Restart R**, and make sure week 47 is in `data/raw/` (13 files, not 12).
</details>

## Marking guide (10 points)
| Criterion | Points |
|---|---|
| The pipeline runs end to end and `check-project.R` shows all ticks | 4 |
| Both additions (the new log column and the new check) work | 2 |
| Clear commit message and the work is pushed | 1 |
| Reflection is honest, specific and mentions how week 47 behaved | 2 |
| Code is tidy: comments, no leftover test code you do not understand | 1 |

## Stretch (optional)
1. Make a week 48 file by copying week 47 and changing the dates and case IDs. Does the pipeline still run?
2. Write the number of quarantined rows into the quality log as a new column.
3. Move the guard demo (`broken <- ...`) into its own script, so the main pipeline stays short.
