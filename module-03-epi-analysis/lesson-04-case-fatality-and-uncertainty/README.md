# Lesson 3.4: Case fatality and uncertainty
**Video length:** about 12 minutes · **Practice:** 25 minutes · **Quiz:** 5 questions

## In this lesson
- Case fatality rate (CFR): deaths among cases
- Why a CFR from few deaths is **uncertain**
- Write `cfr_ci()`: the CFR with an exact 95% confidence interval
- Chart it with error bars, and read it honestly

## Step files (`code/`)
| Folder | What it adds | Check result |
|---|---|---|
| `step-01-ci-function/` | `cfr_ci(deaths, cases)` | a named vector: `cfr_pct`, `lower`, `upper` |
| `step-02-cfr-table/` | `cfr_table()` for every state (uses `map2()` and `unnest_wider()`) | Lagos 7.1 (3.5 to 12.7); Enugu 6.5 (3.4 to 11.1); Borno 2.2 (0.8 to 4.7); Kano 0.9 (0 to 4.7) |
| `step-03-chart/` | `cfr_chart()`: points with interval lines | `Saved output/figures/cfr_by_state.png` |
| `step-04-overall/` | all cases together | `Overall CFR: 3.7 % (95% CI 2.5 to 5.2)` |

## The code you write
```r
cfr_ci <- function(deaths, cases) {
  ci <- binom.test(deaths, cases)$conf.int
  c(cfr_pct = round(deaths / cases * 100, 1),
    lower   = round(ci[1] * 100, 1),
    upper   = round(ci[2] * 100, 1))
}
```
```r
cfr <- cfr_table(linelist)
```

## The ideas
| Idea | Meaning |
|---|---|
| CFR | Deaths / cases x 100 |
| confidence interval | A range that probably contains the true value. Wide range = we are not sure |
| `binom.test(deaths, cases)` | An exact test for a proportion; `$conf.int` gives the interval |
| `map2(a, b, f)` | Apply `f` to pairs of values from `a` and `b` |
| `unnest_wider()` | Turn a list column of named vectors into separate columns |
| overlapping intervals | If two states' intervals overlap, we cannot say their CFRs really differ |

## Do not over-read small numbers
Lagos: 10 deaths in 140 cases, CFR 7.1% (3.5 to 12.7). Kano: 1 death in 116 cases, CFR 0.9% (0 to 4.7). The points look very different, but the intervals **overlap**: with so few deaths we cannot say Lagos is truly deadlier than Kano. Also, the CFR here counts all cases, including those that may still have an unknown outcome. In a report, show the interval and write "cannot be distinguished" when they overlap.

## Common mistakes
| Problem | Fix |
|---|---|
| `cfr_ci` returns an error for 0 cases | `binom.test(0, 0)` fails. Check the group has cases first |
| The CFR is higher than expected | Check that cases = all cases (including recovered) and deaths = outcome `Died` only |
| `unnest_wider` says `must be a list` | `mutate(ci = map2(...))` must produce a **list**; check you used `map2()` |
| Interval lower limit is exactly 0 | Normal when there is 1 death: the exact interval starts at 0 |

## Next
Lesson 3.5: age and sex.
