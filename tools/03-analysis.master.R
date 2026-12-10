#@ lesson-01-time-place-person | step-01-load | helpers | libs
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

#@ lesson-01-time-place-person | step-01-load | pipeline | head
# 03-analysis.R
# Module 3: time, place and person: the epi analysis of the cleaned line list.
#
# SIMULATED DATA: state and LGA names are real places, but every case is invented.
# Run this file from your project folder (the one that contains data/, R/ and scripts/).

library(readr)
library(dplyr)
library(here)

source(here("R", "epi_functions.R"))

#@ lesson-01-time-place-person | step-01-load | pipeline | load
# 1. LOAD THE CLEAN DATA ----------------------------------------------------------
# The answer-key line list: the 12 weeks (2026-W35 to 2026-W46) cleaned in Module 2.
linelist <- read_csv(here("data", "clean", "linelist_clean.csv"), show_col_types = FALSE)
cat("Cases:", nrow(linelist), " Weeks:", n_distinct(linelist$epi_week), "\n")

#@ lesson-01-time-place-person | step-02-count-function | helpers | countpct
# Count cases for one or more columns, and add the percentage of all cases.
count_pct <- function(df, ...) {
  df |>
    count(..., name = "cases") |>
    mutate(percent = round(cases / sum(cases) * 100, 1))
}

#@ lesson-01-time-place-person | step-03-time | pipeline | time
# 2. TIME: how many cases in each week? ------------------------------------------------
by_week <- count_pct(linelist, epi_week)
print(by_week)

#@ lesson-01-time-place-person | step-04-place | pipeline | place
# 3. PLACE: which states? ---------------------------------------------------------------
by_state <- count_pct(linelist, state) |> arrange(desc(cases))
print(by_state)

#@ lesson-01-time-place-person | step-05-person | pipeline | person
# 4. PERSON: sex and case status ---------------------------------------------------------
by_sex    <- count_pct(linelist, sex)
by_status <- count_pct(linelist, status)
print(by_sex)
print(by_status)

#@ lesson-02-the-epi-curve | step-01-first-curve | helpers | curve
# The epi curve: cases per reporting week
epi_curve <- function(df) {
  weekly <- count(df, epi_week, name = "cases")
  ggplot(weekly, aes(x = epi_week, y = cases)) +
    geom_col(fill = bdl_teal) +
    labs(title = "Cases by reporting week", x = "Epidemiological week", y = "Cases") +
    theme_minimal(base_size = 12) +
    theme(axis.text.x = element_text(angle = 45, hjust = 1))
}

#@ lesson-02-the-epi-curve | step-01-first-curve | pipeline | curve
# 5. THE EPI CURVE ---------------------------------------------------------------------------
epi_curve(linelist)

#@ lesson-02-the-epi-curve | step-02-save-it | pipeline | savecurve
dir.create(here("output", "figures"), recursive = TRUE, showWarnings = FALSE)
ggsave(here("output", "figures", "epi_curve.png"), epi_curve(linelist), width = 8, height = 4.5, dpi = 150)
cat("Saved output/figures/epi_curve.png\n")

#@ lesson-02-the-epi-curve | step-03-by-state | helpers | curve
# The epi curve: cases per reporting week (by_state = TRUE gives one panel per state)
epi_curve <- function(df, by_state = FALSE) {
  weekly <- if (by_state) count(df, epi_week, state, name = "cases") else count(df, epi_week, name = "cases")
  p <- ggplot(weekly, aes(x = epi_week, y = cases)) +
    geom_col(fill = bdl_teal) +
    labs(title = "Cases by reporting week", x = "Epidemiological week", y = "Cases") +
    theme_minimal(base_size = 12) +
    theme(axis.text.x = element_text(angle = 45, hjust = 1))
  if (by_state) p <- p + facet_wrap(vars(state))
  p
}

#@ lesson-02-the-epi-curve | step-03-by-state | pipeline | savestate
ggsave(here("output", "figures", "epi_curve_by_state.png"), epi_curve(linelist, by_state = TRUE),
       width = 10, height = 6, dpi = 150)
cat("Saved output/figures/epi_curve_by_state.png\n")

#@ lesson-02-the-epi-curve | step-04-mark-the-peak | helpers | peak
# The week with the most cases
peak_week <- function(df) {
  weekly <- count(df, epi_week, name = "cases")
  weekly$epi_week[which.max(weekly$cases)]
}

#@ lesson-02-the-epi-curve | step-04-mark-the-peak | helpers | curve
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

#@ lesson-02-the-epi-curve | step-04-mark-the-peak | pipeline | peak
cat("The peak week was", peak_week(linelist), "\n")
ggsave(here("output", "figures", "epi_curve.png"), epi_curve(linelist), width = 8, height = 4.5, dpi = 150)

#@ lesson-03-rates-not-counts | step-01-population | pipeline | population
# 6. RATES: cases per 100,000 people ------------------------------------------------------
population <- read_csv(here("data", "reference", "population.csv"), show_col_types = FALSE)
print(population)

#@ lesson-03-rates-not-counts | step-02-incidence | helpers | incidence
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

#@ lesson-03-rates-not-counts | step-02-incidence | pipeline | incidence
incidence <- incidence_table(linelist, population)
print(incidence)

#@ lesson-03-rates-not-counts | step-03-compare-ranks | pipeline | ranks
# Does the ranking change when we use rates instead of counts?
ranks <- incidence |>
  mutate(rank_rate = row_number(), rank_cases = min_rank(desc(cases))) |>
  select(state, cases, incidence_per_100k, rank_cases, rank_rate)
print(ranks)

#@ lesson-03-rates-not-counts | step-04-chart | helpers | incchart
# A bar chart of incidence, highest at the top
incidence_chart <- function(incidence) {
  ggplot(incidence, aes(x = reorder(state, incidence_per_100k), y = incidence_per_100k)) +
    geom_col(fill = bdl_coral) +
    coord_flip() +
    labs(title = "Cases per 100,000 people", x = NULL, y = "Cases per 100,000") +
    theme_minimal(base_size = 12)
}

#@ lesson-03-rates-not-counts | step-04-chart | pipeline | incchart
ggsave(here("output", "figures", "incidence_by_state.png"), incidence_chart(incidence),
       width = 7, height = 4, dpi = 150)
cat("Saved output/figures/incidence_by_state.png\n")

#@ lesson-04-case-fatality-and-uncertainty | step-01-ci-function | helpers | cfrci
# Case fatality rate, as a percentage, with an exact 95% confidence interval
cfr_ci <- function(deaths, cases) {
  ci <- binom.test(deaths, cases)$conf.int
  c(cfr_pct = round(deaths / cases * 100, 1),
    lower   = round(ci[1] * 100, 1),
    upper   = round(ci[2] * 100, 1))
}

#@ lesson-04-case-fatality-and-uncertainty | step-02-cfr-table | helpers | cfrtable
# CFR with its confidence interval, for each state
cfr_table <- function(df) {
  df |>
    group_by(state) |>
    summarise(cases = n(), deaths = sum(outcome == "Died", na.rm = TRUE), .groups = "drop") |>
    mutate(ci = map2(deaths, cases, cfr_ci)) |>
    unnest_wider(ci) |>
    arrange(desc(cases))
}

#@ lesson-04-case-fatality-and-uncertainty | step-02-cfr-table | pipeline | cfr
# 7. CASE FATALITY: deaths among cases, with uncertainty ---------------------------------------
cfr <- cfr_table(linelist)
print(cfr)

#@ lesson-04-case-fatality-and-uncertainty | step-03-chart | helpers | cfrchart
# CFR by state, with the confidence interval as a line
cfr_chart <- function(cfr) {
  ggplot(cfr, aes(x = reorder(state, cfr_pct), y = cfr_pct)) +
    geom_pointrange(aes(ymin = lower, ymax = upper), colour = bdl_teal) +
    coord_flip() +
    labs(title = "Case fatality rate by state", subtitle = "Point = estimate, line = 95% confidence interval",
         x = NULL, y = "CFR (%)") +
    theme_minimal(base_size = 12)
}

#@ lesson-04-case-fatality-and-uncertainty | step-03-chart | pipeline | cfrchart
ggsave(here("output", "figures", "cfr_by_state.png"), cfr_chart(cfr), width = 7, height = 4, dpi = 150)
cat("Saved output/figures/cfr_by_state.png\n")

#@ lesson-04-case-fatality-and-uncertainty | step-04-overall | pipeline | cfrall
# All states together
cfr_all <- cfr_ci(sum(linelist$outcome == "Died", na.rm = TRUE), nrow(linelist))
cat("Overall CFR:", cfr_all[["cfr_pct"]], "% (95% CI", cfr_all[["lower"]], "to", cfr_all[["upper"]], ")\n")

#@ lesson-05-age-and-sex | step-01-age-groups | helpers | agegroup
# Add an age_group column: 0-4, 5-14, 15-44, 45-64, 65+
add_age_group <- function(df) {
  df |>
    mutate(age_group = cut(age, breaks = c(-Inf, 4, 14, 44, 64, Inf),
                           labels = c("0-4", "5-14", "15-44", "45-64", "65+")))
}

#@ lesson-05-age-and-sex | step-01-age-groups | pipeline | agegroup
# 8. AGE AND SEX ----------------------------------------------------------------------------------
linelist <- add_age_group(linelist)
count_pct(linelist, age_group)

#@ lesson-05-age-and-sex | step-02-age-sex-table | helpers | agesextable
# Cases by age group and sex, side by side
age_sex_table <- function(df) {
  df |>
    add_age_group() |>
    count(age_group, sex) |>
    pivot_wider(names_from = sex, values_from = n, values_fill = 0) |>
    mutate(total = Female + Male)
}

#@ lesson-05-age-and-sex | step-02-age-sex-table | pipeline | agesextable
age_sex <- age_sex_table(linelist)
print(age_sex)
cat("Median age:", median(linelist$age, na.rm = TRUE), "years\n")

#@ lesson-05-age-and-sex | step-03-pyramid | helpers | pyramid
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

#@ lesson-05-age-and-sex | step-03-pyramid | pipeline | pyramid
ggsave(here("output", "figures", "age_sex_pyramid.png"), age_sex_pyramid(linelist), width = 7, height = 4, dpi = 150)
cat("Saved output/figures/age_sex_pyramid.png\n")

#@ lesson-06-trends-and-alerts | step-01-weekly-trend | helpers | trend
# Cases per week, with a 3-week average and the change since last week (%)
weekly_trend <- function(df) {
  df |>
    count(epi_week, name = "cases") |>
    arrange(epi_week) |>
    mutate(avg_3wk    = round((cases + lag(cases) + lag(cases, 2)) / 3, 1),
           change_pct = round((cases / lag(cases) - 1) * 100, 1))
}

#@ lesson-06-trends-and-alerts | step-01-weekly-trend | pipeline | trend
# 9. TRENDS AND ALERTS -----------------------------------------------------------------------------
trend <- weekly_trend(linelist)
print(trend)

#@ lesson-06-trends-and-alerts | step-02-flag-rising | helpers | rising
# Flag a week as "rising" when cases went up two weeks in a row
flag_rising <- function(trend) {
  trend |>
    mutate(rising = coalesce(cases > lag(cases) & lag(cases) > lag(cases, 2), FALSE))
}

#@ lesson-06-trends-and-alerts | step-02-flag-rising | pipeline | rising
trend <- flag_rising(trend)
cat("Rising weeks:", paste(trend$epi_week[trend$rising], collapse = ", "), "\n")

#@ lesson-06-trends-and-alerts | step-03-state-signal | helpers | signal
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

#@ lesson-06-trends-and-alerts | step-03-state-signal | pipeline | signal
state_signal <- latest_week_signal(linelist)
print(state_signal)

#@ lesson-06-trends-and-alerts | step-04-chart | helpers | trendchart
# Weekly cases as bars, with the 3-week average as a line
trend_chart <- function(trend) {
  ggplot(trend, aes(x = epi_week)) +
    geom_col(aes(y = cases), fill = bdl_teal) +
    geom_line(aes(y = avg_3wk, group = 1), colour = bdl_coral, linewidth = 1.2, na.rm = TRUE) +
    labs(title = "Weekly cases and 3-week average", x = "Epidemiological week", y = "Cases") +
    theme_minimal(base_size = 12) +
    theme(axis.text.x = element_text(angle = 45, hjust = 1))
}

#@ lesson-06-trends-and-alerts | step-04-chart | pipeline | trendchart
ggsave(here("output", "figures", "weekly_trend.png"), trend_chart(trend), width = 8, height = 4.5, dpi = 150)
cat("Saved output/figures/weekly_trend.png\n")

#@ lesson-07-key-messages-and-report-tables | step-01-key-messages | helpers | messages
# Sentences that write themselves from the numbers
key_messages <- function(df, population) {
  inc   <- incidence_table(df, population)
  top   <- count(df, state, sort = TRUE)[1, ]
  deaths <- sum(df$outcome == "Died", na.rm = TRUE)
  cfr   <- cfr_ci(deaths, nrow(df))
  weekly <- count(df, epi_week, name = "cases")
  c(
    sprintf("%d cases were reported in %d weeks (%s to %s).",
            nrow(df), n_distinct(df$epi_week), min(df$epi_week), max(df$epi_week)),
    sprintf("%s reported the most cases: %d of %d (%.1f%%).",
            top$state, top$n, nrow(df), top$n / nrow(df) * 100),
    sprintf("%s had the highest incidence: %.1f cases per 100,000 people.",
            inc$state[1], inc$incidence_per_100k[1]),
    sprintf("Overall, %d cases died (CFR %.1f%%, 95%% CI %.1f to %.1f).",
            deaths, cfr[["cfr_pct"]], cfr[["lower"]], cfr[["upper"]]),
    sprintf("The peak week was %s, with %d cases.", peak_week(df), max(weekly$cases))
  )
}

#@ lesson-07-key-messages-and-report-tables | step-01-key-messages | pipeline | messages
# 10. REPORT OUTPUTS: sentences and tables for the report -----------------------------------------------
messages <- key_messages(linelist, population)
writeLines(messages)

#@ lesson-07-key-messages-and-report-tables | step-02-save-tables | pipeline | tables
dir.create(here("output", "tables"), recursive = TRUE, showWarnings = FALSE)
write_csv(trend,       here("output", "tables", "weekly_trend.csv"))
write_csv(incidence,   here("output", "tables", "incidence_by_state.csv"))
write_csv(cfr,         here("output", "tables", "cfr_by_state.csv"))
write_csv(age_sex,     here("output", "tables", "age_sex.csv"))
write_csv(state_signal, here("output", "tables", "state_signal.csv"))
cat("Saved 5 tables to output/tables/\n")

#@ lesson-07-key-messages-and-report-tables | step-03-save-messages | pipeline | savemessages
writeLines(messages, here("output", "key_messages.txt"))
cat("Saved output/key_messages.txt\n")
cat("Analysis done: ", length(list.files(here("output", "figures"))), " figures, ",
    length(list.files(here("output", "tables"))), " tables, ", length(messages), " key messages\n", sep = "")
