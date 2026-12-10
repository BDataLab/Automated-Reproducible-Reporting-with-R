# Exercise 3.4: a CFR with its uncertainty
**Time:** 25 minutes · **File:** `starter.R`

## What to do
1. Write `cfr_ci(deaths, cases)`: it returns a **named** vector `cfr_pct`, `lower`, `upper` (percentages, one decimal, exact 95% confidence interval with `binom.test()`).
2. Write `intervals_overlap(a, b)`: `a` and `b` are two results of `cfr_ci()`. Return `TRUE` if their confidence intervals overlap.

## How to run it
Copy `starter.R` into your project's `scripts/` folder, fill in the TODOs, and run the whole file. If you did not follow the lessons, first copy the files in this lesson's `code/end/` folder into your project (the data are in `data/clean/` and `data/reference/`).

## What you should see
```
  ✔ Borno: 6 deaths in 276 cases gives 2.2, 0.8 and 4.7
  ✔ the result has the names cfr_pct, lower, upper
  ✔ all cases: 31 deaths in 847 gives 3.7, 2.5 and 5.2
  ✔ Kano (1 death in 116) has a lower limit of 0 and an upper limit of 4.7
  ✔ Lagos and Kano overlap
  ✔ two clearly different intervals do not overlap

All 6 checks passed. Well done!
```

## Hints
<details><summary>Hint 1</summary>

`binom.test(6, 276)$conf.int` gives two numbers between 0 and 1: the lower and the upper limit. Multiply by 100 and round.
</details>

<details><summary>Hint 2</summary>

`c(cfr_pct = ..., lower = ..., upper = ...)` builds a named vector. For `intervals_overlap()`, refer to the parts with `a[["lower"]]`.
</details>

<details><summary>Hint 3: the full solution</summary>

```r
cfr_ci <- function(deaths, cases) {
  ci <- binom.test(deaths, cases)$conf.int
  c(cfr_pct = round(deaths / cases * 100, 1),
    lower   = round(ci[1] * 100, 1),
    upper   = round(ci[2] * 100, 1))
}

intervals_overlap <- function(a, b) {
  a[["lower"]] <= b[["upper"]] && b[["lower"]] <= a[["upper"]]
}
```
</details>

## Stretch (optional)
Does any pair of states have intervals that do NOT overlap? What does that tell you about comparing states with so few deaths?
