# Module 1 cheat sheet (print this)

## Project
```r
library(here)
here()                                  # project root
here("data", "raw", "file.csv")         # a portable path
```

## Import and look
```r
raw <- read_csv(here("data", "raw", "file.csv"), col_types = cols(.default = col_character()))
glimpse(raw)            nrow(raw)            ncol(raw)
head(raw, 8)            count(raw, state)
raw |> select(case_id, state) |> head(8)
```

## Find problems
```r
count(raw, sex)
raw |> filter(is.na(age) | !str_detect(age, "^[0-9]+$")) |> count(age)
raw |> mutate(n = suppressWarnings(as.numeric(age))) |> filter(n < 0 | n > 110)
sum(duplicated(raw))
```

## Clean (assign every time!)
```r
clean <- raw   |> mutate(across(everything(), ~ str_squish(.x)))
clean <- clean |> mutate(across(everything(), ~ na_if(.x, "")))
clean <- clean |> mutate(state = str_to_title(str_remove(state, "(?i) *state$")))
clean <- clean |> mutate(sex = case_when(str_to_lower(sex) %in% c("f", "female") ~ "Female",
                                         str_to_lower(sex) %in% c("m", "male")   ~ "Male",
                                         TRUE ~ NA_character_))
clean <- clean |> mutate(across(c(report_date, onset_date), ~ as_date(parse_date_time(.x, orders = c("Ymd", "dmY")))))
clean <- clean |> mutate(age = suppressWarnings(as.numeric(age)), age = if_else(age < 0 | age > 110, NA_real_, age))
clean <- clean |> distinct(case_id, .keep_all = TRUE)
clean <- clean |> mutate(epi_week = format(report_date, "%G-W%V"), .before = report_date)
```

## Check and save
```r
stopifnot("message" = condition)                      # stops if FALSE
write_csv(clean, here("output", "file.csv"))
```

## Git
```bash
git status          git add .          git commit -m "Clear message"
git log --oneline   git push
```

## Golden rules
1. Never edit raw data. 2. Inspect before you clean. 3. One fix per step, check after each.
4. Assign your results (`clean <- clean |> ...`). 5. Fail loudly. 6. Never push real patient data.
