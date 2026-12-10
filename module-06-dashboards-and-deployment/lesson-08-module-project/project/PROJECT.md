# Module 6 project: a Signals page

**Time:** 60 to 90 minutes · **Files you change:** `site/index.qmd` only · **Check:** `scripts/check-project.R`

## The brief
The Director reads the dashboard on Monday. She asks: *"Where should I look first? Which states have more cases this week than usual?"*

In Module 3 you made `latest_week_signal()`: for each state it compares the cases of the latest week with the average of the 4 weeks before, and flags the states where the cases are at least 1.5 times higher (and at least 5). Put that answer on the dashboard, on its own page.

## What to build
A new page called **Signals** in `site/index.qmd`, with:
1. a value box titled **States with a signal**, showing how many states have a signal (red when there is at least one, green when there are none);
2. a card with a table of those states: the state, the cases in the latest week, the average of the 4 weeks before, and the ratio;
3. a sentence instead of the table when no state has a signal: `No state shows a signal in the latest week.`

Then build the whole site with one command: `Rscript scripts/06-build-site.R`.

## Steps
1. Start from your project after lesson 6.7 (or copy `lesson-07-keep-it-up-to-date/code/end/` into your project, with the Module 5 end files).
2. Open `site/index.qmd`. At the end of the file add a level-1 heading `# Signals`. That is a new page.
3. Under it, add a `## Row` with the value box. You need the table of signals first:
   `signals <- latest_week_signal(linelist) |> filter(signal)`
4. Add another `## Row` with a chunk for the table. Use `knitr::kable(format = "html")`.
5. Handle the case with no signals (`nrow(signals) == 0`).
6. Press **Render** on `site/index.qmd` and look at the page.
7. Build everything: `Rscript scripts/06-build-site.R`. Open `docs/index.html` in your browser.
8. Run the check: `Rscript scripts/check-project.R`.
9. Test the empty case: build for an earlier week, for example `Rscript scripts/06-build-site.R 2026-W40`. What does the Signals page say?

## Checklist
- [ ] The dashboard has a page called Signals
- [ ] The value box shows how many states have a signal
- [ ] The table lists the states: Niger shows 28 cases in 2026-W46, against an average of 13
- [ ] A sentence is shown when there is no signal
- [ ] `Rscript scripts/06-build-site.R` ends with `7 reports, 0 broken links`
- [ ] The check shows `All 9 checks passed`
- [ ] You have committed your work with a message that says what you changed

## Hints
<details><summary>Hint 1: the value box</summary>

````
```{r}
#| content: valuebox
#| title: "States with a signal"
signals <- latest_week_signal(linelist) |> filter(signal)
list(icon = "exclamation-triangle", color = "danger", value = nrow(signals))
```
````
For the colour: `color = if (nrow(signals) > 0) "danger" else "success"`.
</details>

<details><summary>Hint 2: the table</summary>

`select()` can rename columns as it picks them: `select(State = state, Ratio = ratio)`. Backticks are needed for names with spaces: `` `Latest week` = latest_cases ``.
</details>

<details><summary>Hint 3: the empty case</summary>

In a card, the last value of the chunk is shown. Make it a sentence with `knitr::asis_output("No state shows a signal in the latest week.")` in an `if`, and the table in the `else`.
</details>

The full answer is in `solution/site/index.qmd`.

## Marking guide
| Level | What you did |
|---|---|
| Done | The page exists, the table is right, and the check passes |
| Good | The empty case is handled, and you tested an earlier week |
| Excellent | You committed with a clear message and you can explain why `week_to` makes the signal change |

## Reflection (write 3 sentences)
1. Which part took longest, and why?
2. What would break if someone changed the name of a column in `latest_week_signal()`?
3. Who will read this page, and what will they do after reading it?

## Stretch ideas
- Add the signal table to the **By state** tabs: one line per state saying "signal" or "no signal".
- Put a small `Last built: ...` text at the bottom of the page with `Sys.time()`.
- Make the threshold a parameter, `min_ratio`, passed from the build script.
