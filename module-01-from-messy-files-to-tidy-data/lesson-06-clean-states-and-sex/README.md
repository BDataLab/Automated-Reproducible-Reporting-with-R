# Lesson 1.6: Clean the missing values, states and sex
**Video length:** about 11 minutes · **Practice:** 25 minutes · **Quiz:** 5 questions

## In this lesson
- Start a new table, `clean`, from `raw` (we never change `raw`)
- Turn blanks and the word `unknown` into real missing values (`NA`)
- Fix the **state** names with `str_remove()` and `str_to_title()`
- Fix **sex** with `case_when()`
- **Check after every step** with `count()`

## Step files (`code/`)
| File | What it adds | Check result (week 2026-W40) |
|---|---|---|
| `step-01-missing.R` | `clean <- raw |> ...` (blanks and "unknown" become `NA`) | outcome: 98 Recovered, 3 `NA` |
| `step-02-state.R` | state names fixed | 5 states: Borno 62, Enugu 21, Kano 7, Lagos 10, Rivers 1 |
| `step-03-sex.R` | sex recoded | Female 54, Male 47 |

## The code you write
```r
# 3a. Blanks and the word "unknown" become real missing values (NA)
clean <- raw |>
  mutate(across(everything(), ~ str_squish(.x))) |>
  mutate(across(everything(), ~ na_if(.x, ""))) |>
  mutate(across(everything(), ~ na_if(.x, "unknown")))

# 3b. State: remove the word "State", fix capitals
clean <- clean |>
  mutate(state = str_to_title(str_remove(state, "(?i) *state$")))

# 3c. Sex: F / female / f -> Female ; M / male / m -> Male
clean <- clean |>
  mutate(sex = case_when(
    str_to_lower(sex) %in% c("f", "female") ~ "Female",
    str_to_lower(sex) %in% c("m", "male")   ~ "Male",
    TRUE ~ NA_character_))
```

## The ideas
| Idea | Meaning |
|---|---|
| `mutate()` | Change or add columns |
| `across(everything(), ~ ...)` | Do the same thing to **every** column |
| `str_squish()` | Remove extra spaces at the start, the end and in the middle |
| `na_if(x, "unknown")` | Turn the value `"unknown"` into `NA` |
| `str_remove(state, "(?i) *state$")` | Remove the word "state" at the end. `(?i)` ignores capitals, ` *` allows spaces before it, `$` means "at the end" |
| `str_to_title()` | `BORNO` and `borno` become `Borno` |
| `case_when()` | Several if/then rules in a row, in order |
| `%in%` | "is one of" |
| `TRUE ~ NA_character_` | "anything else becomes missing" |

## Why we work step by step
We build `clean` in small steps, each followed by a `count()`. If a step breaks something, you see it **immediately**, in that step, instead of hunting through a long chain.
(In lesson 1.8 you will see all these steps written as one pipeline, and prove that it gives the same result.)

## Common mistakes
| Problem | Fix |
|---|---|
| Nothing changed | You forgot to **assign**: it must be `clean <- clean |> ...`. Without `clean <-` the result is only printed |
| `object 'clean' not found` | Run step 1 first (it creates `clean`) |
| The word "State" is still there | Check the regex: `"(?i) *state$"` (spaces matter) |
| `Borno` and `borno` both remain | You skipped `str_to_title()` |
| All sex values became `NA` | Check the spelling inside `c("f", "female")`. They must be lower case, because we convert with `str_to_lower()` first |

## Next
Lesson 1.7: clean the dates, ages and duplicates.
