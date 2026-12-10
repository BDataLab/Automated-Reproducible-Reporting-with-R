# Module 4 project: make the report yours
**Time:** 60 to 90 minutes · **Check file:** `check-project.R` · **Model solution:** `solution/` (open after you try)

## The brief
Your manager has read the weekly situation report and says: "Good. Now make it ours, and show me where in the states the burden sits. Add the **top 5 LGAs**, and tell me in the first box how many LGAs are affected."

## Before you start
Your project must contain the report from the end of lesson 4.7: `reports/sitrep.qmd`, `reports/typst-template.typ`, `reports/typst-show.typ`, `reports/logo.png` and `R/report_helpers.R`, plus `R/epi_functions.R` from Module 3. If you did not follow along, copy the files from `lesson-07-put-the-report-together/code/end/`, the logo from `assets/` and the functions from Module 3.

Render `reports/sitrep.qmd` once. It should give a PDF of 5 pages.

## Steps
1. In the YAML header change `org:` to **your own organisation** (or your name).
2. In the setup chunk build a table `top_lgas`: the five LGAs with the most cases, with the columns `lga`, `state`, `cases` and `percent` (percent of all cases, one decimal), most cases first. Also compute `n_lgas`, the number of different LGAs in the data.
3. In the **Place** section add a table with the label `tbl-lga`, the caption `The five LGAs with the most cases.` and clear column names.
4. Add a sentence above it with `@tbl-lga` and **inline code** for the top LGA, its state and its number of cases. Do not type `117` by hand.
5. Add a **fifth KPI box**, `LGAs affected`, using `n_lgas`.
6. Render. Check the report fits on 5 or 6 pages and no heading sits alone at the bottom of a page. If one does, add a `{{< pagebreak >}}`.
7. Copy `check-project.R` into `scripts/` and run it. Aim for all ticks.
8. **Commit and push** with a clear message (for example `Add top LGAs table and LGA count to the situation report`).
9. Write a **reflection** (5 to 8 sentences) in `notes/module-4-reflection.md`:
   - Which part of the report would you show a manager first, and why?
   - One thing in the report that could mislead a reader, and how you warn them.
   - What would break if someone changed the data file? What would update by itself?
   - How long would this report take to rebuild by hand each week?

## What you should see (the end of the check)
```
Your changes
  ✔ the organisation is your own (not 'Business Data Laboratory')
  ✔ there is a table with the label tbl-lga
  ✔ the table shows Maiduguri with 117 cases
  ✔ the text refers to the table with @tbl-lga
  ✔ there are now 5 KPI boxes (one new box about LGAs)
  ✔ the numbers come from code: '117' is not typed in the .qmd file

What must not be lost
  ✔ the 'Simulated data' notice is still in the report
  ✔ the report keeps its page breaks (at least 3)

All 10 checks passed. Well done!
```

## Checklist
- [ ] The report renders from top to bottom with no errors
- [ ] The organisation, table, sentence and fifth KPI box are in
- [ ] No number is typed by hand in the text
- [ ] `check-project.R` shows all ticks
- [ ] `notes/module-4-reflection.md` is written
- [ ] The work is committed and pushed to GitHub
- [ ] The "Simulated data" notice is still there

## Hints
<details><summary>Hint for step 2</summary>

`count(linelist, lga, state, name = "cases")` counts per LGA. Add `percent` with `mutate()`, sort with `arrange(desc(cases))` and keep the top rows with `slice_head(n = 5)`. `n_lgas` is `n_distinct(linelist$lga)`.
</details>

<details><summary>Hint for step 3</summary>

Copy the `tbl-state` chunk in the Place section and change the data, the label, the caption and `col.names`.
</details>

<details><summary>Hint for step 5</summary>

Add a value and a label to the two vectors in the `kpi_row()` call: `n_lgas` and `"LGAs affected"`.
</details>

## Marking guide (10 points)
| Criterion | Points |
|---|---|
| The report renders and `check-project.R` shows all ticks | 4 |
| Numbers come from inline code, the table has a label, caption and a reference | 2 |
| Clear commit message and the work is pushed | 1 |
| Reflection is honest, specific, and names one thing that could mislead | 2 |
| The PDF looks tidy: no lonely headings, simulated-data notice kept | 1 |

## Stretch (optional)
1. Change the brand colour in the template and re-render. What else changes by itself?
2. Add an LGA chart next to the table.
3. Make a second report for one state only, for example Borno, by filtering `linelist` in the setup chunk.
