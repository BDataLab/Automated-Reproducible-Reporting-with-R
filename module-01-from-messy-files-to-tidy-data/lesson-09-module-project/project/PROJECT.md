# Module 1 project: clean a week you have not seen
**Time:** 60 to 90 minutes · **Check file:** `check-project.R` · **Model solution:** `solution.R` (open after you try)

## The brief
Your manager has sent week **2026-W41**. Use your cleaning script from lesson 1.8 to clean it, prove it is clean, save it, and share your work.

## Steps
1. Open `scripts/01-clean.R` (your finished script from lesson 1.8).
2. Change `week <- "2026-W40"` to `week <- "2026-W41"`.
3. Run the **whole** script. All your checks must pass, and it must save `output/linelist_2026-W41_clean.csv`.
4. **Add one check of your own** to the checks section (for example: no `onset_date` later than its `report_date`, or `epi_week` equals the week you asked for).
5. Copy `check-project.R` into `scripts/` and run it. Aim for all ticks.
6. **Commit and push** your work with a clear message (for example `Clean week 41 and add an onset-date check`).
7. Write a **reflection** (5 to 8 sentences) in `notes/module-1-reflection.md`:
   - What was the hardest step, and why?
   - What problem in W41 surprised you?
   - What would you do differently next time?
   - How long did the same job take you in the old way (Excel and copy-paste), compared with running your script?

## What you should see
```
Week 2026-W41
  ✔ the file was saved
  ✔ the right number of rows (87)
  ✔ the same cases as the answer key
  ✔ state names are all correct
  ✔ sex values are all correct
  ✔ report and onset dates are all correct
  ✔ epi_week is correct
  ✔ impossible and missing ages became NA, other ages unchanged

All 8 checks passed. Well done!
```

## Checklist
- [ ] `week` is `"2026-W41"`
- [ ] The script runs from top to bottom with no errors
- [ ] All your checks pass, including **one you wrote yourself**
- [ ] `check-project.R` shows all ticks
- [ ] `notes/module-1-reflection.md` is written
- [ ] The work is committed with a clear message and pushed to GitHub
- [ ] No real patient data anywhere in the repository (the data here are simulated)

## Hints
<details><summary>If a tick is missing</summary>

Run `count(clean, state)`, `count(clean, sex)`, `range(clean$report_date)` and `summary(clean$age)`, and compare with what you expect. The problem list from lesson 1.5 tells you which fix each problem needs.
</details>

<details><summary>If your script fails halfway</summary>

Read the red error message: it names the check or the line. Fix that step and run the whole file again from the top, after **Session → Restart R**.
</details>

## Marking guide (10 points, for self-assessment or a course reviewer)
| Criterion | Points |
|---|---|
| The script runs end to end on W41 and `check-project.R` shows all ticks | 4 |
| You wrote one extra check that makes sense and passes | 2 |
| Clear commit message and the work is pushed | 1 |
| Reflection is honest, specific and mentions at least one surprise | 2 |
| Code is tidy: comments, one idea per step, no leftover test code | 1 |

## Stretch (optional)
1. Also clean **W36** and **W40** by changing `week` and running again. `check-project.R` will check them too.
2. How many times did you have to change `week` by hand? How would it feel with 12 weeks? Write one sentence: this is the problem Module 2 solves.
