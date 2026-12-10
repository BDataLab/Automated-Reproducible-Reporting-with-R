# Exercise 1.7: finish cleaning week 2026-W41
**Time:** 30 minutes · **File:** `starter.R`

## What to do
The import, missing values, states and sex are done for you. Write the last **four** steps:
1. Turn `report_date` and `onset_date` into real dates (both formats appear)
2. Turn `age` into a number; impossible ages (below 0 or above 110) become `NA`
3. Keep one row per `case_id`
4. Add an `epi_week` column made from `report_date`

## What you should see
```
  ✔ report_date is a real date
  ✔ onset_date is a real date
  ✔ no missing dates
  ✔ age is a number
  ✔ no impossible ages remain
  ✔ 6 missing ages
  ✔ 87 rows after removing the duplicate
  ✔ epi_week is 2026-W41 for every row

All 8 checks passed. Well done!
```

## Hints
<details><summary>Hint 1</summary>

The code is the same as `step-01-dates.R` to `step-04-epi-week.R`. The table is called `clean` in both.
</details>

<details><summary>Hint 2</summary>

Do the steps one at a time and look at the result after each one: `range(clean$report_date)`, `summary(clean$age)`, `nrow(clean)`, `count(clean, epi_week)`.
</details>

<details><summary>Hint 3: the full solution</summary>

```r
clean <- clean |>
  mutate(across(c(report_date, onset_date),
                ~ as_date(parse_date_time(.x, orders = c("Ymd", "dmY")))))

clean <- clean |>
  mutate(age = suppressWarnings(as.numeric(age)),
         age = if_else(age < 0 | age > 110, NA_real_, age))

clean <- clean |>
  distinct(case_id, .keep_all = TRUE)

clean <- clean |>
  mutate(epi_week = format(report_date, "%G-W%V"), .before = report_date)
```
</details>

## Stretch (optional)
Week 41 has 12 rows with a day-first date. After parsing, confirm that **none** of the dates is `NA`, and that every `report_date` falls between 5 and 11 October 2026 (`range(clean$report_date)`). Why can an `onset_date` be earlier than that?
