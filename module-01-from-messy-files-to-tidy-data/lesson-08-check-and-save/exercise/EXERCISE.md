# Exercise 1.8: write your own checks, and make one fail on purpose
**Time:** 25 minutes · **File:** `starter.R`

## What to do
The first line of the starter runs your finished cleaning script and gives you `clean` (week 2026-W40). Then:
1. **Check** that every `epi_week` looks like `2026-W40` (4 digits, a `W`, 2 digits). Store `TRUE` or `FALSE` in `epi_week_ok`.
2. **Check** that no `report_date` is in the future. Store the result in `no_future_dates`.
3. **Break a copy on purpose** (set one state to `"Zulu"`) and prove your state check catches it. Store `TRUE` in `bad_copy_caught` if the check produced an error.

## What you should see
```
  ✔ your epi_week check says TRUE
  ✔ your future-dates check says TRUE
  ✔ your check caught the broken copy
  ✔ the real data was left untouched (no state called Zulu)
  ✔ the clean file was saved to output/

All 5 checks passed. Well done!
```

## Hints
<details><summary>Hint 1</summary>

`grepl("^[0-9]{4}-W[0-9]{2}$", x)` is TRUE when `x` looks like `2026-W40`. Wrap it in `all()` to test every row.
</details>

<details><summary>Hint 2</summary>

`Sys.Date()` is today's date. `all(clean$report_date <= Sys.Date())` is TRUE if no date is later than today.
</details>

<details><summary>Hint 3: the full solution</summary>

```r
epi_week_ok     <- all(grepl("^[0-9]{4}-W[0-9]{2}$", clean$epi_week))
no_future_dates <- all(clean$report_date <= Sys.Date())

bad <- clean
bad$state[1] <- "Zulu"
result <- try(stopifnot("unknown state found" = all(bad$state %in% valid_states)), silent = TRUE)
bad_copy_caught <- inherits(result, "try-error")
```
</details>

## Stretch (optional)
Write a **new** check that no `onset_date` is later than its `report_date` (a case cannot be reported before it starts). Does it pass for W40?
