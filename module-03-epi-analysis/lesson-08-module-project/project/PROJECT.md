# Module 3 project: add the place story
**Time:** 60 to 90 minutes · **Check file:** `check-project.R` · **Model solution:** `solution/` (open after you try)

## The brief
Your manager has seen the weekly analysis and says: "States are too big. Which **LGAs** carry the burden? Add that, with a chart, and put it in the key messages."

## Before you start
Your project must contain `R/epi_functions.R` and `scripts/03-analysis.R` as they were at the end of lesson 3.7. If you did not follow along, copy them from `lesson-07-key-messages-and-report-tables/code/end/`. The data are in `data/clean/` and `data/reference/`.

## Steps
1. Run `scripts/03-analysis.R` from top to bottom. It should finish with `Analysis done: 6 figures, 5 tables, 5 key messages`.
2. In `R/epi_functions.R` write **`top_lgas(df, n = 5)`**: the `n` LGAs with the most cases, with the columns `lga`, `state`, `cases` and `percent` (percent of **all** cases, one decimal), most cases first.
3. Write **`top_lgas_chart(top)`**: a horizontal bar chart of those LGAs, coloured by state.
4. In `scripts/03-analysis.R` use them: print the table, save the chart to `output/figures/top_lgas.png` and the table to `output/tables/top_lgas.csv`.
5. Add a **sixth sentence** to `key_messages()`, for example: `Maiduguri (Borno) had the most cases of any LGA: 117.`
6. Run the whole script again. It should now say `6 figures, 6 tables, 6 key messages`.
7. Copy `check-project.R` into `scripts/` and run it. Aim for all ticks.
8. **Commit and push** with a clear message (for example `Add top LGAs table, chart and key message`).
9. Write a **reflection** (5 to 8 sentences) in `notes/module-3-reflection.md`:
   - Which finding surprised you most (state rates, the CFR interval, the Niger signal, or the LGAs)?
   - One thing you would not claim from this data, and why.
   - Where would a number be most likely to mislead a manager?
   - How long would these tables and charts take in Excel, each week?

## What you should see (the end of the check)
```
Your new key message
  ✔ output/key_messages.txt has 6 sentences
  ✔ one sentence names Maiduguri and 117 cases

All 13 checks passed. Well done!
```

## Checklist
- [ ] The script runs from top to bottom with no errors
- [ ] `top_lgas()` and `top_lgas_chart()` are in `R/epi_functions.R`, not pasted into the script
- [ ] The new figure, table and sixth key message are saved
- [ ] `check-project.R` shows all ticks
- [ ] `notes/module-3-reflection.md` is written
- [ ] The work is committed and pushed to GitHub
- [ ] No real patient data anywhere in the repository (the data here are simulated)

## Hints
<details><summary>Hint for step 2</summary>

`count(df, lga, state, name = "cases")` counts per LGA. Add `percent` with `mutate()`, sort with `arrange(desc(cases))` and keep the top rows with `slice_head(n = n)`.
</details>

<details><summary>Hint for step 3</summary>

Copy `incidence_chart()` from lesson 3.3 and change the data and the title. Use `aes(fill = state)`.
</details>

<details><summary>Hint for step 5</summary>

Inside `key_messages()`, call `top_lgas(df, n = 1)` and use `sprintf()` with `%s` for the names and `%d` for the number of cases, as in the other sentences.
</details>

## Marking guide (10 points)
| Criterion | Points |
|---|---|
| The script runs end to end and `check-project.R` shows all ticks | 4 |
| `top_lgas()` and the chart are reusable functions in `R/` | 2 |
| Clear commit message and the work is pushed | 1 |
| Reflection is honest, specific, and names one thing you would not claim | 2 |
| Code is tidy: comments, one idea per step, no leftover test code | 1 |

## Stretch (optional)
1. Make the chart show the top 10 LGAs. What changes in the story?
2. Add LGA incidence if you can find a population per LGA. Why is this hard with our data? (There is no LGA population in `data/reference/`.)
3. Add a seventh sentence about the state signal: `Niger reported 28 cases in the latest week, 2.2 times its recent average.`
