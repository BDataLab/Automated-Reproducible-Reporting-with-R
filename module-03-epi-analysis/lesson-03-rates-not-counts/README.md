# Lesson 3.3: Rates, not counts
**Video length:** about 11 minutes · **Practice:** 25 minutes · **Quiz:** 5 questions

## In this lesson
- Why a bigger state naturally has more cases
- Read the state populations and join them to the cases
- Compute **incidence per 100,000 people** with `incidence_table()`
- See how the ranking changes, and chart it

## Step files (`code/`)
| Folder | What it adds | Check result |
|---|---|---|
| `step-01-population/` | read `data/reference/population.csv` | 6 states and their populations |
| `step-02-incidence/` | `incidence_table()` with a safety check | Borno 6.6, Enugu 5.6, Niger 2.2, Lagos 1.5, Kano 1.2, Rivers 0.9 |
| `step-03-compare-ranks/` | rank by cases and by rate | Niger 5th by cases, 3rd by rate; Lagos 3rd to 4th; Kano 4th to 5th |
| `step-04-chart/` | `incidence_chart()` saved as a figure | `Saved output/figures/incidence_by_state.png` |

## The code you write
```r
incidence_table <- function(df, population) {
  out <- df |>
    count(state, name = "cases") |>
    left_join(population, by = "state") |>
    mutate(incidence_per_100k = round(cases / population * 100000, 1)) |>
    arrange(desc(incidence_per_100k))
  stopifnot("every state must have a population" = !anyNA(out$population))
  out
}
```

## The ideas
| Idea | Meaning |
|---|---|
| incidence per 100,000 | cases / population x 100,000: cases adjusted for the size of the population |
| `left_join(x, by = "state")` | Add the columns of another table, matching on `state` |
| `row_number()`, `min_rank()` | Rank positions in a column |
| `reorder(state, value)` | Sort bars by a value in a chart |
| `stopifnot()` | Stop if a check is not true: here, a state has no population |

## Why rates?
Lagos has 140 cases and Niger 86, so Lagos looks worse. But Lagos has 9.1 million people and Niger 4.0 million. Per 100,000 people Niger (2.2) is above Lagos (1.5). Counts say where the cases are; rates say where the **risk** is higher. A report needs both. Note: these rates add up all 12 weeks (cumulative), and the population figures are 2006 census counts, used only as illustrative denominators.

## Common mistakes
| Problem | Fix |
|---|---|
| A state shows `NA` for population | The state name does not match exactly (spelling, capital letters). Check with `anti_join()` or `setdiff(df$state, population$state)` |
| Incidence is 0.0 for everyone | You divided by 100,000 instead of multiplying. It is cases / population x 100,000 |
| The join gives more rows than before | The population table has duplicate states. It must have one row per state |
| The chart sorts alphabetically | Use `reorder(state, incidence_per_100k)` |

## Next
Lesson 3.4: case fatality, and how sure we can be.
