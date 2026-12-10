# Exercise 3.3: SOLUTION

library(readr)
library(dplyr)
library(ggplot2)
library(here)
source(here("R", "course-check.R"))
source(here("R", "epi_functions.R"))      # your functions from the lessons (bdl_teal, count_pct, ...)

safe <- function(expr) tryCatch(expr, error = function(e) FALSE)

linelist   <- read_csv(here("data", "clean", "linelist_clean.csv"), show_col_types = FALSE)
population <- read_csv(here("data", "reference", "population.csv"), show_col_types = FALSE)

per_100k <- function(cases, population) {
  round(cases / population * 100000, 1)
}

latest <- max(linelist$epi_week)
latest_rates <- linelist |>
  filter(epi_week == latest) |>
  count(state, name = "cases") |>
  right_join(population, by = "state") |>
  mutate(cases = coalesce(cases, 0L),
         rate  = per_100k(cases, population)) |>
  select(state, cases, rate) |>
  arrange(desc(cases))


# ---- self-check: do not edit below this line ----
check_that("per_100k(276, 4171104) is 6.6", safe(per_100k(276, 4171104) == 6.6))
check_that("per_100k() works on whole columns", safe(identical(per_100k(c(276, 45), c(4171104, 5198716)), c(6.6, 0.9))))
check_that("latest_rates has all 6 states", safe(nrow(latest_rates) == 6 && setequal(latest_rates$state, population$state)))
check_that("Niger had 28 cases in the latest week, a rate of 0.7", safe({ n <- latest_rates[latest_rates$state == "Niger", ]; n$cases == 28 && n$rate == 0.7 }))
check_that("Kano shows 0 cases, not a missing row", safe(latest_rates$cases[latest_rates$state == "Kano"] == 0))
check_that("the table starts with Niger (most cases)", safe(latest_rates$state[1] == "Niger"))
check_summary()
