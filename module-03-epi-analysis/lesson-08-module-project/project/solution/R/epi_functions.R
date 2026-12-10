# epi_functions.R
# Reusable functions for the epi analysis (Module 3).
#
# SIMULATED DATA: state and LGA names are real places, but every case is invented.
# This file only DEFINES functions. Load it with:  source(here("R", "epi_functions.R"))

library(readr)
library(dplyr)
library(tidyr)
library(purrr)
library(ggplot2)
library(here)

# BDL colours, used in every chart
bdl_teal  <- "#034E54"
bdl_coral <- "#FA7D6B"

# Count cases for one or more columns, and add the percentage of all cases.
count_pct <- function(df, ...) {
  df |>
    count(..., name = "cases") |>
    mutate(percent = round(cases / sum(cases) * 100, 1))
}

# The epi curve: cases per reporting week (by_state = TRUE gives one panel per state)
epi_curve <- function(df, by_state = FALSE) {
  weekly <- if (by_state) count(df, epi_week, state, name = "cases") else count(df, epi_week, name = "cases")
  overall <- count(df, epi_week, name = "cases")
  p <- ggplot(weekly, aes(x = epi_week, y = cases)) +
    geom_col(fill = bdl_teal) +
    labs(title = "Cases by reporting week",
         subtitle = paste0("Peak: ", peak_week(df), " (", max(overall$cases), " cases)"),
         x = "Epidemiological week", y = "Cases") +
    theme_minimal(base_size = 12) +
    theme(axis.text.x = element_text(angle = 45, hjust = 1))
  if (by_state) p <- p + facet_wrap(vars(state))
  p
}

# The week with the most cases
peak_week <- function(df) {
  weekly <- count(df, epi_week, name = "cases")
  weekly$epi_week[which.max(weekly$cases)]
}

# Cases per 100,000 people, by state (cumulative over the weeks in the data)
incidence_table <- function(df, population) {
  out <- df |>
    count(state, name = "cases") |>
    left_join(population, by = "state") |>
    mutate(incidence_per_100k = round(cases / population * 100000, 1)) |>
    arrange(desc(incidence_per_100k))
  stopifnot("every state must have a population" = !anyNA(out$population))
  out
}

# A bar chart of incidence, highest at the top
incidence_chart <- function(incidence) {
  ggplot(incidence, aes(x = reorder(state, incidence_per_100k), y = incidence_per_100k)) +
    geom_col(fill = bdl_coral) +
    coord_flip() +
    labs(title = "Cases per 100,000 people", x = NULL, y = "Cases per 100,000") +
    theme_minimal(base_size = 12)
}

# Case fatality rate, as a percentage, with an exact 95% confidence interval
cfr_ci <- function(deaths, cases) {
  ci <- binom.test(deaths, cases)$conf.int
  c(cfr_pct = round(deaths / cases * 100, 1),
    lower   = round(ci[1] * 100, 1),
    upper   = round(ci[2] * 100, 1))
}

# CFR with its confidence interval, for each state
cfr_table <- function(df) {
  df |>
    group_by(state) |>
    summarise(cases = n(), deaths = sum(outcome == "Died", na.rm = TRUE), .groups = "drop") |>
    mutate(ci = map2(deaths, cases, cfr_ci)) |>
    unnest_wider(ci) |>
    arrange(desc(cases))
}

# CFR by state, with the confidence interval as a line
cfr_chart <- function(cfr) {
  ggplot(cfr, aes(x = reorder(state, cfr_pct), y = cfr_pct)) +
    geom_pointrange(aes(ymin = lower, ymax = upper), colour = bdl_teal) +
    coord_flip() +
    labs(title = "Case fatality rate by state", subtitle = "Point = estimate, line = 95% confidence interval",
         x = NULL, y = "CFR (%)") +
    theme_minimal(base_size = 12)
}

# Add an age_group column: 0-4, 5-14, 15-44, 45-64, 65+
add_age_group <- function(df) {
  df |>
    mutate(age_group = cut(age, breaks = c(-Inf, 4, 14, 44, 64, Inf),
                           labels = c("0-4", "5-14", "15-44", "45-64", "65+")))
}

# Cases by age group and sex, side by side
age_sex_table <- function(df) {
  df |>
    add_age_group() |>
    count(age_group, sex) |>
    pivot_wider(names_from = sex, values_from = n, values_fill = 0) |>
    mutate(total = Female + Male)
}

# An age-sex pyramid: males to the left, females to the right
age_sex_pyramid <- function(df) {
  df |>
    add_age_group() |>
    count(age_group, sex) |>
    mutate(n = if_else(sex == "Male", -n, n)) |>
    ggplot(aes(x = age_group, y = n, fill = sex)) +
    geom_col() +
    coord_flip() +
    scale_y_continuous(labels = abs) +
    scale_fill_manual(values = c(Female = bdl_coral, Male = bdl_teal)) +
    labs(title = "Cases by age group and sex", x = "Age group", y = "Cases", fill = NULL) +
    theme_minimal(base_size = 12)
}

# Cases per week, with a 3-week average and the change since last week (%)
weekly_trend <- function(df) {
  df |>
    count(epi_week, name = "cases") |>
    arrange(epi_week) |>
    mutate(avg_3wk    = round((cases + lag(cases) + lag(cases, 2)) / 3, 1),
           change_pct = round((cases / lag(cases) - 1) * 100, 1))
}

# Flag a week as "rising" when cases went up two weeks in a row
flag_rising <- function(trend) {
  trend |>
    mutate(rising = coalesce(cases > lag(cases) & lag(cases) > lag(cases, 2), FALSE))
}

# For each state: cases in the latest week against the average of the 4 weeks before
latest_week_signal <- function(df, baseline_weeks = 4, min_cases = 5) {
  weeks  <- sort(unique(df$epi_week))
  latest <- weeks[length(weeks)]
  before <- weeks[(length(weeks) - baseline_weeks):(length(weeks) - 1)]
  df |>
    count(state, epi_week, name = "cases") |>
    complete(state, epi_week = weeks, fill = list(cases = 0)) |>
    group_by(state) |>
    summarise(latest_cases = sum(cases[epi_week == latest]),
              baseline_avg = round(mean(cases[epi_week %in% before]), 1),
              .groups = "drop") |>
    mutate(ratio  = round(latest_cases / baseline_avg, 1),
           signal = latest_cases >= min_cases & ratio >= 1.5) |>
    arrange(desc(ratio))
}

# Weekly cases as bars, with the 3-week average as a line
trend_chart <- function(trend) {
  ggplot(trend, aes(x = epi_week)) +
    geom_col(aes(y = cases), fill = bdl_teal) +
    geom_line(aes(y = avg_3wk, group = 1), colour = bdl_coral, linewidth = 1.2, na.rm = TRUE) +
    labs(title = "Weekly cases and 3-week average", x = "Epidemiological week", y = "Cases") +
    theme_minimal(base_size = 12) +
    theme(axis.text.x = element_text(angle = 45, hjust = 1))
}

# Sentences that write themselves from the numbers
key_messages <- function(df, population) {
  inc   <- incidence_table(df, population)
  top   <- count(df, state, sort = TRUE)[1, ]
  deaths <- sum(df$outcome == "Died", na.rm = TRUE)
  cfr   <- cfr_ci(deaths, nrow(df))
  weekly <- count(df, epi_week, name = "cases")
  lga   <- top_lgas(df, n = 1)
  c(
    sprintf("%d cases were reported in %d weeks (%s to %s).",
            nrow(df), n_distinct(df$epi_week), min(df$epi_week), max(df$epi_week)),
    sprintf("%s reported the most cases: %d of %d (%.1f%%).",
            top$state, top$n, nrow(df), top$n / nrow(df) * 100),
    sprintf("%s had the highest incidence: %.1f cases per 100,000 people.",
            inc$state[1], inc$incidence_per_100k[1]),
    sprintf("Overall, %d cases died (CFR %.1f%%, 95%% CI %.1f to %.1f).",
            deaths, cfr[["cfr_pct"]], cfr[["lower"]], cfr[["upper"]]),
    sprintf("The peak week was %s, with %d cases.", peak_week(df), max(weekly$cases)),
    sprintf("%s (%s) had the most cases of any LGA: %d.", lga$lga, lga$state, lga$cases)
  )
}

# The LGAs with the most cases
top_lgas <- function(df, n = 5) {
  df |>
    count(lga, state, name = "cases") |>
    mutate(percent = round(cases / nrow(df) * 100, 1)) |>
    arrange(desc(cases)) |>
    slice_head(n = n)
}

# A bar chart of the top LGAs
top_lgas_chart <- function(top) {
  ggplot(top, aes(x = reorder(lga, cases), y = cases, fill = state)) +
    geom_col() +
    coord_flip() +
    scale_fill_manual(values = c(Borno = bdl_teal, Enugu = bdl_coral, Lagos = "#2D7F87", Kano = "#8A3A2C", Niger = "#FDD3CA", Rivers = "#0B2F33")) +
    labs(title = "LGAs with the most cases", x = NULL, y = "Cases", fill = NULL) +
    theme_minimal(base_size = 12)
}
