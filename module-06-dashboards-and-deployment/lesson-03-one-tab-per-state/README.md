# Lesson 6.3: One tab per state
**Video length:** about 12 minutes · **Practice:** 25 minutes · **Quiz:** 5 questions

## In this lesson
- Write a loop that makes one tab for each state
- Print Markdown from code with `results: asis`
- Put a sentence of numbers in each tab
- Add the parameter `week_to` to the dashboard, as in Module 5

## Step files (`code/`)
Each step folder holds the files of your project at that point (`site/`, `R/`, `scripts/`). Copy one into your project folder to catch up. Before lesson 6.1, copy the Module 5 end files into your project (`module-05-parameterized-reporting/lesson-07-one-command/code/end/`), and `R/epi_functions.R` from Module 3.

| Folder | What it adds | Check result |
|---|---|---|
| `step-01-a-loop/` | a page `# By state` with a loop: one tab and one epi curve per state | six tabs, six charts |
| `step-02-numbers-in-each-tab/` | a sentence with the cases, deaths and peak week of each state | `Borno: 276 cases, 6 deaths, peak in week 2026-W42.` |
| `step-03-choose-the-week/` | `params: week_to` and a filter in the setup chunk | a dashboard as of an earlier week |

## The code you write
`````
# By state

## Row {.tabset}

```{r}
#| results: asis
states <- sort(unique(linelist$state))

for (st in states) {
  one  <- filter(linelist, state == st)
  died <- sum(one$outcome == "Died", na.rm = TRUE)
  cat("### ", st, "\n\n", sep = "")      # a level-3 heading makes one tab
  cat(sprintf("**%s:** %d cases, %d deaths, peak in week %s.\n\n", st, nrow(one), died, peak_week(one)))
  print(epi_curve(one))                   # nothing is printed by itself inside a loop
  cat("\n\n")
}
```
`````

## The ideas
| Idea | Meaning |
|---|---|
| a loop writes the dashboard | A chunk with `results: asis` can print Markdown headings. Quarto reads them like headings you typed |
| `cat("### ", st, ...)` | Prints a level-3 heading: in a tabset row, each one makes a new tab |
| `print(plot)` | Inside a loop a chart is not shown unless you print it |
| `sprintf()` | Builds a sentence from numbers: `%s` for text, `%d` for whole numbers |
| `\n\n` | Markdown needs a blank line after a heading: two line breaks |
| `params: week_to` | The same idea as Module 5: a value you can change from outside. Here it limits the data to the weeks up to it |
| a new state | A new state in the data gets its own tab, with no edit to the dashboard |

## What you should see
A page **By state** with six tabs (Borno, Enugu, Kano, Lagos, Niger, Rivers). Each tab has a sentence (Borno: 276 cases, 6 deaths) and its epi curve. Rendered with `-P week_to:2026-W40`, the Overview says 397 cases.

## Common mistakes
| Problem | Fix |
|---|---|
| The tabs show the code of the loop | The chunk needs `#| results: asis` |
| Only the last chart is shown | Charts inside a loop must be printed: `print(epi_curve(one))` |
| The headings are not tabs | The row needs `{.tabset}`, and the heading must start a new line, after a blank line: `cat("### ", st, "\n\n")` |
| `object 'params' not found` | The `params:` block is missing from the YAML of the dashboard |
| The numbers do not change with `week_to` | The filter `epi_week <= params$week_to` is missing from the setup chunk |

## Next
Lesson 6.4: a page that lists every report.
