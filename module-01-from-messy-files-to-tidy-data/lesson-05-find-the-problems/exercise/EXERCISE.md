# Exercise 1.5: find the problems in week 2026-W41
**Time:** 25 minutes · **File:** `starter.R`

## What to do
Week 2026-W41 was not used in the lesson. Inspect it like a detective and record what you found:
1. How many **different spellings** of the state names are there?
2. How many ages are **impossible** (below 0 or above 110)?
3. How many rows have a **day-first date** (with a `/`) in `onset_date` or `report_date`?
4. How many rows are **completely duplicated**?
5. How many rows have a **blank outcome**?

Tip: use `count()` to look first, then calculate each number with code.

## What you should see
```
  ✔ 9 different state spellings
  ✔ 1 impossible age
  ✔ 12 rows with a day-first date
  ✔ 1 duplicated row
  ✔ 2 blank outcomes

All 5 checks passed. Well done!
```

## Hints
<details><summary>Hint 1</summary>

Start with `count(w41, state)`, `count(w41, sex)` and `count(w41, outcome)` to look. Then turn each finding into one number.
</details>

<details><summary>Hint 2</summary>

- Spellings: `n_distinct(w41$state)`
- Impossible ages: make a numeric copy with `suppressWarnings(as.numeric(w41$age))`, then `sum(x < 0 | x > 110, na.rm = TRUE)`
- Day-first dates: `sum(str_detect(w41$onset_date, "/") | str_detect(w41$report_date, "/"), na.rm = TRUE)`
</details>

<details><summary>Hint 3: the full solution</summary>

```r
n_state_spellings <- n_distinct(w41$state)
age_number        <- suppressWarnings(as.numeric(w41$age))
n_impossible_ages <- sum(age_number < 0 | age_number > 110, na.rm = TRUE)
n_dayfirst_rows   <- sum(str_detect(w41$onset_date, "/") | str_detect(w41$report_date, "/"), na.rm = TRUE)
n_duplicate_rows  <- sum(duplicated(w41))
n_blank_outcome   <- sum(is.na(w41$outcome))
```
</details>

## Stretch (optional)
How many **different codes** does W41 use for sex? (Answer: 8: the same eight as in W40.) What does that tell you about whether the cleaning rules from W40 will work on W41?
