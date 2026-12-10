# Module 5 project: a report you can tune
**Time:** 60 to 90 minutes · **Check file:** `check-project.R` · **Model solution:** `solution/` (open after you try)

## The brief
Your manager says: "The LGA table is useful, but five LGAs is too many for a state with only a few cases and too few for Lagos. Let me choose how many. And I want the whole set of reports made in one go, with three LGAs each."

## Before you start
Your project must contain the files from the end of lesson 5.7: `reports/sitrep.qmd`, `R/render_helpers.R`, `R/report_helpers.R`, `scripts/05-render-reports.R` and the template files, plus `reports/logo.png` and `R/epi_functions.R`. If you did not follow along, copy them from `lesson-07-one-command/code/end/`.

Run `Rscript scripts/05-render-reports.R` once. It should end with `Rendered 7 reports for 2026-W46 ... 7 ok, 0 failed`.

## Steps
1. In the YAML header of `reports/sitrep.qmd` add a **third parameter**, `top_n`, with the default `5`.
2. In the setup chunk change `slice_head(n = 5)` so that it uses `params$top_n`.
3. In `R/render_helpers.R` give `render_report()` a new argument `top_n = 5` and pass it on in `execute_params`.
4. In `scripts/05-render-reports.R` add a column `top_n = 3` to the table of jobs, so that every report shows three LGAs.
5. Render one report by hand with `quarto render reports/sitrep.qmd -P state:Borno -P top_n:2`. The LGA table must have two rows.
6. Run the whole script. Open two PDFs and look at the LGA table.
7. Copy `check-project.R` into `scripts/` and run it. Aim for all ticks.
8. **Commit and push** with a clear message (for example `Add top_n parameter and make all reports with 3 LGAs`).
9. Write a **reflection** (5 to 8 sentences) in `notes/module-5-reflection.md`:
   - Which parameter would you add next, and why?
   - What would go wrong if someone passed `top_n = 0` or `top_n = "five"`? Where would you check it?
   - One sentence in the report that could become false when a parameter changes, and how you made it safe.
   - How long would it take to make these 7 reports by hand each week?

## What you should see (the end of the check)
```
The parameter
  ✔ sitrep.qmd has a new parameter top_n with a default of 5
  ✔ the LGA table uses params$top_n (not a typed 5)
  ✔ with top_n = 2 the Borno table shows Maiduguri and Konduga but not Jere
  ✔ with the default the Borno table shows all four Borno LGAs, Bama included

The script
  ✔ render_report() has a top_n argument and passes it on
  ✔ the script asks for top_n = 3
  ✔ the script runs with exit status 0

The reports
  ✔ all 7 PDFs are in output/reports/
  ✔ manifest.csv lists 7 reports, all ok

All 9 checks passed. Well done!
```

## Checklist
- [ ] `top_n` is a parameter, with a default, used by the LGA table
- [ ] `render_report()` passes it on, and the script asks for 3
- [ ] The 7 reports are made in one command, with 0 failures
- [ ] `check-project.R` shows all ticks
- [ ] `notes/module-5-reflection.md` is written
- [ ] The work is committed and pushed to GitHub
- [ ] The reports still say that the data are simulated

## Hints
<details><summary>Hint for step 2</summary>

`slice_head(n = params$top_n)`. A parameter is read with `params$name` anywhere in the report.
</details>

<details><summary>Hint for step 3</summary>

`render_report <- function(state, week_to = "2026-W46", first_week = "2026-W35", top_n = 5, out_dir = ...)` and `execute_params = list(state = state, week_to = week_to, top_n = top_n)`.
</details>

<details><summary>Hint for step 4</summary>

`tibble(state = states, week_to = week_to, top_n = 3)`. `pmap()` passes every column to `render_report()` by name.
</details>

## Marking guide (10 points)
| Criterion | Points |
|---|---|
| `check-project.R` shows all ticks | 4 |
| The parameter is used everywhere: no typed 5 left in the report or the table | 2 |
| Clear commit message and the work is pushed | 1 |
| Reflection is honest, specific, and names a sentence that could become false | 2 |
| Tidy: comments, no leftover test code, no stray PDFs in `reports/` | 1 |

## Stretch (optional)
1. Stop with a clear message when `top_n` is not a whole number of at least 1 (see lesson 5.6).
2. Let the script take `top_n` from the command line as a second argument.
3. Add a parameter `min_cases` and skip the states with fewer cases than that.
