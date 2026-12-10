# Lesson 3.2: The epi curve
**Video length:** about 12 minutes · **Practice:** 25 minutes · **Quiz:** 5 questions

## In this lesson
- Draw an epi curve: cases per reporting week, with `ggplot2`
- Save it as a PNG with `ggsave()` into `output/figures/`
- Show one panel per state with an argument, `by_state = TRUE`
- Find and print the **peak week**

## Step files (`code/`)
| Folder | What it adds | Check result |
|---|---|---|
| `step-01-first-curve/` | `epi_curve()` and the first plot | a bar chart of 12 weeks |
| `step-02-save-it/` | `ggsave()` to `output/figures/epi_curve.png` | `Saved output/figures/epi_curve.png` |
| `step-03-by-state/` | the argument `by_state` and `facet_wrap()` | six panels: Borno early, Niger last |
| `step-04-mark-the-peak/` | `peak_week()` and a subtitle | `The peak week was 2026-W42` |

## The code you write
```r
epi_curve <- function(df, by_state = FALSE) {
  weekly <- if (by_state) count(df, epi_week, state, name = "cases") else count(df, epi_week, name = "cases")
  p <- ggplot(weekly, aes(x = epi_week, y = cases)) +
    geom_col(fill = bdl_teal) +
    labs(title = "Cases by reporting week", x = "Epidemiological week", y = "Cases") +
    theme_minimal(base_size = 12) +
    theme(axis.text.x = element_text(angle = 45, hjust = 1))
  if (by_state) p <- p + facet_wrap(vars(state))
  p
}
ggsave(here("output", "figures", "epi_curve.png"), epi_curve(linelist), width = 8, height = 4.5, dpi = 150)
```

## The ideas
| Idea | Meaning |
|---|---|
| epi curve | A bar chart of cases over time: the most important picture of an outbreak |
| `ggplot()` + `geom_col()` | Start a chart; draw bars whose height is a column |
| `aes(x = ..., y = ...)` | Which columns go on which axis |
| `facet_wrap(vars(state))` | One small chart (panel) per state |
| `ggsave()` | Save the chart as an image file |
| `dir.create(..., recursive = TRUE)` | Make the folder if it does not exist |

## What the picture shows
The all-states curve rises to a peak in W42 (102 cases) and then falls. The by-state panels tell a different story: **Borno** peaks early (W40, 60 cases), **Enugu** in W42 (54), **Lagos** in W43 and W44 (31), and **Niger** is still rising in the last week (28 cases in W46). One curve hides several outbreaks.

## Common mistakes
| Problem | Fix |
|---|---|
| The plot does not appear in `Rscript` | It is saved to `Rplots.pdf`. In RStudio it shows in the Plots pane. Use `ggsave()` to get a real file |
| `cannot open file` when saving | The `output/figures/` folder does not exist: use `dir.create(..., recursive = TRUE)` |
| Week labels overlap | Rotate them: `theme(axis.text.x = element_text(angle = 45, hjust = 1))` |
| Bars are not in week order | `epi_week` text sorts correctly (`2026-W35`, `2026-W36`...). If you changed it to a number, change it back |

## Next
Lesson 3.3: rates, not counts.
