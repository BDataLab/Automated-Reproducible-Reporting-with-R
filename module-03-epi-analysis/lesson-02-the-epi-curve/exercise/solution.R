# Exercise 3.2: SOLUTION

library(readr)
library(dplyr)
library(ggplot2)
library(here)
source(here("R", "course-check.R"))
source(here("R", "epi_functions.R"))      # your functions from the lessons (bdl_teal, count_pct, ...)

safe <- function(expr) tryCatch(expr, error = function(e) FALSE)

linelist   <- read_csv(here("data", "clean", "linelist_clean.csv"), show_col_types = FALSE)
population <- read_csv(here("data", "reference", "population.csv"), show_col_types = FALSE)

peak_week <- function(df) {
  weekly <- count(df, epi_week, name = "cases")
  weekly$epi_week[which.max(weekly$cases)]
}

curve_for_state <- function(df, state_name) {
  weekly <- df |> filter(state == state_name) |> count(epi_week, name = "cases")
  ggplot(weekly, aes(x = epi_week, y = cases)) +
    geom_col(fill = bdl_teal) +
    labs(title = paste("Cases by week:", state_name), x = "Epidemiological week", y = "Cases") +
    theme_minimal(base_size = 12)
}


# ---- self-check: do not edit below this line ----
lagos <- safe(curve_for_state(linelist, "Lagos"))
check_that("the peak week of all cases is 2026-W42", safe(identical(peak_week(linelist), "2026-W42")))
check_that("the peak week of Borno is 2026-W40", safe(identical(peak_week(filter(linelist, state == "Borno")), "2026-W40")))
check_that("curve_for_state() returns a ggplot", safe(inherits(lagos, "ggplot")))
check_that("the title contains the state name (Lagos)", safe(grepl("Lagos", lagos$labels$title, fixed = TRUE)))
check_that("the tallest bar for Lagos is 31 cases", safe(max(layer_data(lagos)$y) == 31))
check_summary()
