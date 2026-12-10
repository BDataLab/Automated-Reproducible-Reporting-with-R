# Lesson 6.2: Layout: tabs and pages
**Video length:** about 12 minutes · **Practice:** 20 minutes · **Quiz:** 5 questions

## In this lesson
- Put two cards side by side in one row
- Group cards in tabs, so more fits on one screen
- Split the dashboard into pages
- Choose what goes first

## Step files (`code/`)
Each step folder holds the files of your project at that point (`site/`, `R/`, `scripts/`). Copy one into your project folder to catch up. Before lesson 6.1, copy the Module 5 end files into your project (`module-05-parameterized-reporting/lesson-07-one-command/code/end/`), and `R/epi_functions.R` from Module 3.

| Folder | What it adds | Check result |
|---|---|---|
| `step-01-side-by-side/` | the epi curve and a table of cases by state in one row | two cards next to each other |
| `step-02-tabs/` | a `### Column {.tabset}` with two tabs: By state and By age and sex | a card with two tabs |
| `step-03-two-pages/` | `# Overview` and `# Details`: the tabs move to a second page | two pages at the top of the dashboard |

## The code you write
`````
# Overview

## Row {height=20%}
... the value boxes ...

## Row

```{r}
#| title: "Cases per week"
epi_curve(linelist)
```

# Details

## Row {.tabset}

```{r}
#| title: "By state"
count_pct(linelist, state) |>
  arrange(desc(cases)) |>
  knitr::kable(format = "html", col.names = c("State", "Cases", "%"))
```

```{r}
#| title: "By age and sex"
age_sex_pyramid(linelist)
```
`````

## The ideas
| Idea | Meaning |
|---|---|
| cards side by side | Two chunks in the same `## Row` sit next to each other |
| `### Column` | A level-3 heading inside a row starts a column: the cards under it are stacked |
| `{.tabset}` | On a row or column: its cards become tabs. The `title` of each card is the name of its tab |
| `# Page` | A level-1 heading starts a new page. The page names appear at the top of the dashboard |
| `knitr::kable(format = "html")` | A table for a web page. In a dashboard use `"html"`, not `"pipe"` or `"latex"` |
| first screen | The first thing on the first page is what most people will see. Put the answer there: four numbers and one chart |

## What you should see
Step 3: a dashboard with two pages, **Overview** (four boxes and the epi curve) and **Details** (a card with two tabs: the table of cases by state, and the age-sex pyramid). Clicking a page name at the top switches pages.

## Common mistakes
| Problem | Fix |
|---|---|
| A table shows as code or as `|---|` | In a dashboard, print tables with `knitr::kable(format = "html")` |
| The tabs are cards stacked on top of each other | Put `{.tabset}` after `## Row` (or after `### Column`) |
| A tab has no name | The `#| title:` of the card is the name. Add one |
| The page name is `Untitled` | Write a level-1 heading `# Overview` before the first row |
| The first page is empty | Cards before the first `# Page` heading go on the first page: keep the setup chunk with `include: false` |

## Next
Lesson 6.3: one tab per state, written by a loop.
