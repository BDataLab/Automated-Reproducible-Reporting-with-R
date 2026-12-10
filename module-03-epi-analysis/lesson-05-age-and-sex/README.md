# Lesson 3.5: Age and sex
**Video length:** about 10 minutes · **Practice:** 20 minutes · **Quiz:** 5 questions

## In this lesson
- Group ages with `cut()`: 0-4, 5-14, 15-44, 45-64, 65+
- Make a table of cases by age group and sex
- Draw an **age-sex pyramid**
- Save it as a figure

## Step files (`code/`)
| Folder | What it adds | Check result |
|---|---|---|
| `step-01-age-groups/` | `add_age_group()` | 0-4: 19, 5-14: 158, 15-44: 478, 45-64: 127, 65+: 65 |
| `step-02-age-sex-table/` | `age_sex_table()` and the median age | Female/Male per group; `Median age: 26 years` |
| `step-03-pyramid/` | `age_sex_pyramid()` saved as a figure | `Saved output/figures/age_sex_pyramid.png` |

## The code you write
```r
add_age_group <- function(df) {
  df |>
    mutate(age_group = cut(age, breaks = c(-Inf, 4, 14, 44, 64, Inf),
                           labels = c("0-4", "5-14", "15-44", "45-64", "65+")))
}
```

## The ideas
| Idea | Meaning |
|---|---|
| `cut(x, breaks, labels)` | Turn numbers into groups. With these breaks a group includes its upper limit (age 4 is `0-4`) |
| factor | A column with a fixed order of values, so the groups stay in age order |
| `pivot_wider()` | Turn the values of one column (Female, Male) into columns |
| `values_fill = 0` | Put 0 where a combination has no cases |
| age-sex pyramid | Two bar charts back to back: males one way, females the other |
| `scale_y_continuous(labels = abs)` | Show the left side's numbers as positive |

## What the data show
Most cases are aged 15 to 44 (478 of 847, 56%). Children aged 5 to 14 are the second largest group (158, 19%). Women make up 53% of cases overall. The median age is 26. Remember: a pyramid of **cases** is not a pyramid of the population: it shows who got sick, not who lives there.

## Common mistakes
| Problem | Fix |
|---|---|
| An age group is `NA` | The age is missing. Count the NAs: `sum(is.na(df$age))`. They are not in any group |
| The groups are in the wrong order | `cut()` with `labels` keeps the order. If you made the labels with text, make it a factor |
| The pyramid shows negative numbers on the left | Add `scale_y_continuous(labels = abs)` |
| `values_fill` error | Use `values_fill = 0` (a number), not `"0"` |

## Next
Lesson 3.6: trends and alerts.
