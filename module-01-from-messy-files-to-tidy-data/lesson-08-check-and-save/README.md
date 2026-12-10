# Lesson 1.8: Prove it is clean: checks, saving and your first commit
**Video length:** about 10 minutes · **Practice:** 25 minutes · **Quiz:** 5 questions

## In this lesson
- Write **checks** with `stopifnot()` that stop the script if the data are wrong
- See a check **fail** on purpose, and read the message
- Save the clean data with `write_csv()`
- See the same cleaning written as **one pipeline**, and prove it gives the same result
- Commit your work

## Step files (`code/`)
| File | What it adds |
|---|---|
| `step-01-checks.R` | Five `stopifnot()` checks |
| `step-02-save.R` | `write_csv()` to `output/linelist_2026-W40_clean.csv` |
| `step-03-one-pipeline.R` | The same cleaning as a single chain, and a proof that it matches |
| `end.R` | The finished `01-clean.R` |

## The code you write
```r
# 4. CHECK: prove the data is clean
valid_states <- c("Borno", "Enugu", "Kano", "Lagos", "Niger", "Rivers")

stopifnot("case_id must be unique"         = !anyDuplicated(clean$case_id))
stopifnot("unknown state found"            = all(clean$state %in% valid_states))
stopifnot("sex must be Female, Male or NA" = all(clean$sex %in% c("Female", "Male", NA)))
stopifnot("age out of range"               = all(clean$age >= 0 & clean$age <= 110, na.rm = TRUE))
stopifnot("unparsed dates"                 = !anyNA(clean$report_date) && !anyNA(clean$onset_date))
cat("All checks passed\n")

# 5. SAVE
dir.create(here("output"), showWarnings = FALSE)
write_csv(clean, here("output", paste0("linelist_", week, "_clean.csv")))
```

## The idea: fail loudly
A check is a rule the data **must** satisfy. `stopifnot("message" = condition)` does nothing if the condition is `TRUE`.
If it is `FALSE`, the script **stops** and shows your message. A loud error is far better than a quiet wrong report.

| Check | Protects you from |
|---|---|
| `case_id must be unique` | Counting a case twice |
| `unknown state found` | A spelling that slipped through, splitting a state |
| `sex must be Female, Male or NA` | A new code nobody anticipated |
| `age out of range` | Typing mistakes like 999 |
| `unparsed dates` | Dates R could not read |

## The one-pipeline version
Everything you wrote in lessons 1.6 and 1.7 can be written as **one chain**. Experts often do this once the steps work. `step-03-one-pipeline.R` shows it and ends with
`stopifnot(identical(clean, clean_one_pipeline))`: proof that the two versions give exactly the same table.

## `output/` and Git
`output/` is in your `.gitignore`, so the saved CSV is **not** committed. That is intended: anyone can rebuild it by running your script.

## Commit your work
```bash
git add .
git commit -m "Clean week 40 with a checked script"
git push
```

## Common mistakes
| Problem | Fix |
|---|---|
| A check fails and you do not know why | Read the message in quotes: it is the text you wrote. Then investigate the column: `count(clean, state)` |
| `Error: 'output' does not exist` | Run `dir.create(here("output"), showWarnings = FALSE)` first (it is in the step) |
| Checks pass but the table looks wrong | A check only catches what you thought to check. Always look at the data too |

## Next
Lesson 1.9: the module project.
