# Exercise 1.6: clean the states and sex in week 2026-W36
**Time:** 25 minutes · **File:** `starter.R`

## What to do
The import and the missing-value step are done for you. Write:
1. the **state** step (remove the word "State", fix the capitals)
2. the **sex** step (`Female` or `Male`)

Check yourself with `count(clean, state)` and `count(clean, sex)` as you go.

## What you should see
```
  ✔ only five clean state names remain
  ✔ Kano has 18 rows and Rivers 10
  ✔ sex contains only Female and Male
  ✔ 19 Female and 16 Male

All 4 checks passed. Well done!
```

## Hints
<details><summary>Hint 1</summary>

Open `code/step-02-state.R` and `code/step-03-sex.R` from the lesson. The code is the same; only the table is `clean` from W36 instead of W40.
</details>

<details><summary>Hint 2</summary>

Remember to assign the result: `clean <- clean |> mutate(...)`. If a check stays crossed even though the code looks right, run `count(clean, state)` and look at what is still wrong.
</details>

<details><summary>Hint 3: the full solution</summary>

```r
clean <- clean |>
  mutate(state = str_to_title(str_remove(state, "(?i) *state$")))

clean <- clean |>
  mutate(sex = case_when(
    str_to_lower(sex) %in% c("f", "female") ~ "Female",
    str_to_lower(sex) %in% c("m", "male")   ~ "Male",
    TRUE ~ NA_character_))
```
</details>

## Stretch (optional)
Write the state step again, but make it fail on purpose (for example, forget the `$`). What does `count(clean, state)` show? Then fix it.
