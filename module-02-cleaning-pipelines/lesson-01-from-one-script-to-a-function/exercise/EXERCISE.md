# Exercise 2.1: turn two cleaning steps into functions
**Time:** 25 minutes · **File:** `starter.R`

## What to do
Write two small functions from the Module 1 cleaning steps:
1. `clean_state(x)`: takes state names, returns clean names
2. `clean_sex(x)`: takes sex values, returns `Female`, `Male` or `NA`

The self-check tests them on small vectors and on the real week 2026-W36.

## How to run it
Copy `starter.R` into your project's `scripts/` folder, fill in the TODOs, and run the whole file. If you did not follow the lessons, first copy the files in this lesson's `code/end/` folder into your project.

## What you should see
```
  ✔ clean_state() fixes capitals, spaces and the word State
  ✔ clean_sex() gives Female, Male or NA
  ✔ on week W36: Kano has 18 rows and Rivers 10
  ✔ on week W36: 19 Female and 16 Male

All 4 checks passed. Well done!
```

## Hints
<details><summary>Hint 1</summary>

A function is the same code, with the thing that changes given a name. In `clean_state <- function(x) { ... }`, `x` stands for any vector of states. The last line inside `{ }` is what comes back.
</details>

<details><summary>Hint 2</summary>

Use lesson 1.6 as your recipe: `str_squish()`, then `str_remove("(?i) *state$")`, then `str_to_title()`. For sex, start with `case_when()` and test `str_to_lower(str_squish(x)) %in% c("f", "female")`.
</details>

<details><summary>Hint 3: the full solution</summary>

```r
clean_state <- function(x) {
  x |>
    str_squish() |>
    str_remove("(?i) *state$") |>
    str_to_title()
}

clean_sex <- function(x) {
  case_when(
    str_to_lower(str_squish(x)) %in% c("f", "female") ~ "Female",
    str_to_lower(str_squish(x)) %in% c("m", "male")   ~ "Male",
    TRUE ~ NA_character_)
}
```
</details>

## Stretch (optional)
Give `clean_state()` a second argument `title = TRUE`. When `title = FALSE` it should not change the capitals. Test it.
