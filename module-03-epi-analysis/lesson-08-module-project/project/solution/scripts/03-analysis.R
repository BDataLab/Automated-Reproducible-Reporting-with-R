# 03-analysis.R
# Module 3: time, place and person: the epi analysis of the cleaned line list.
#
# SIMULATED DATA: state and LGA names are real places, but every case is invented.
# Run this file from your project folder (the one that contains data/, R/ and scripts/).

library(readr)
library(dplyr)
library(here)

source(here("R", "epi_functions.R"))

# 1. LOAD THE CLEAN DATA ----------------------------------------------------------
# The answer-key line list: the 12 weeks (2026-W35 to 2026-W46) cleaned in Module 2.
linelist <- read_csv(here("data", "clean", "linelist_clean.csv"), show_col_types = FALSE)
cat("Cases:", nrow(linelist), " Weeks:", n_distinct(linelist$epi_week), "\n")

# 2. TIME: how many cases in each week? ------------------------------------------------
by_week <- count_pct(linelist, epi_week)
print(by_week)

# 3. PLACE: which states? ---------------------------------------------------------------
by_state <- count_pct(linelist, state) |> arrange(desc(cases))
print(by_state)

# 4. PERSON: sex and case status ---------------------------------------------------------
by_sex    <- count_pct(linelist, sex)
by_status <- count_pct(linelist, status)
print(by_sex)
print(by_status)

# 5. THE EPI CURVE ---------------------------------------------------------------------------
epi_curve(linelist)

dir.create(here("output", "figures"), recursive = TRUE, showWarnings = FALSE)
ggsave(here("output", "figures", "epi_curve.png"), epi_curve(linelist), width = 8, height = 4.5, dpi = 150)
cat("Saved output/figures/epi_curve.png\n")

ggsave(here("output", "figures", "epi_curve_by_state.png"), epi_curve(linelist, by_state = TRUE),
       width = 10, height = 6, dpi = 150)
cat("Saved output/figures/epi_curve_by_state.png\n")

cat("The peak week was", peak_week(linelist), "\n")
ggsave(here("output", "figures", "epi_curve.png"), epi_curve(linelist), width = 8, height = 4.5, dpi = 150)

# 6. RATES: cases per 100,000 people ------------------------------------------------------
population <- read_csv(here("data", "reference", "population.csv"), show_col_types = FALSE)
print(population)

incidence <- incidence_table(linelist, population)
print(incidence)

# Does the ranking change when we use rates instead of counts?
ranks <- incidence |>
  mutate(rank_rate = row_number(), rank_cases = min_rank(desc(cases))) |>
  select(state, cases, incidence_per_100k, rank_cases, rank_rate)
print(ranks)

ggsave(here("output", "figures", "incidence_by_state.png"), incidence_chart(incidence),
       width = 7, height = 4, dpi = 150)
cat("Saved output/figures/incidence_by_state.png\n")

# 7. CASE FATALITY: deaths among cases, with uncertainty ---------------------------------------
cfr <- cfr_table(linelist)
print(cfr)

ggsave(here("output", "figures", "cfr_by_state.png"), cfr_chart(cfr), width = 7, height = 4, dpi = 150)
cat("Saved output/figures/cfr_by_state.png\n")

# All states together
cfr_all <- cfr_ci(sum(linelist$outcome == "Died", na.rm = TRUE), nrow(linelist))
cat("Overall CFR:", cfr_all[["cfr_pct"]], "% (95% CI", cfr_all[["lower"]], "to", cfr_all[["upper"]], ")\n")

# 8. AGE AND SEX ----------------------------------------------------------------------------------
linelist <- add_age_group(linelist)
count_pct(linelist, age_group)

age_sex <- age_sex_table(linelist)
print(age_sex)
cat("Median age:", median(linelist$age, na.rm = TRUE), "years\n")

ggsave(here("output", "figures", "age_sex_pyramid.png"), age_sex_pyramid(linelist), width = 7, height = 4, dpi = 150)
cat("Saved output/figures/age_sex_pyramid.png\n")

# 9. TRENDS AND ALERTS -----------------------------------------------------------------------------
trend <- weekly_trend(linelist)
print(trend)

trend <- flag_rising(trend)
cat("Rising weeks:", paste(trend$epi_week[trend$rising], collapse = ", "), "\n")

state_signal <- latest_week_signal(linelist)
print(state_signal)

ggsave(here("output", "figures", "weekly_trend.png"), trend_chart(trend), width = 8, height = 4.5, dpi = 150)
cat("Saved output/figures/weekly_trend.png\n")

# 10. PLACE, IN MORE DETAIL: the LGAs with the most cases ------------------------------------------
top_lga_tbl <- top_lgas(linelist)
print(top_lga_tbl)
ggsave(here("output", "figures", "top_lgas.png"), top_lgas_chart(top_lga_tbl), width = 7, height = 4, dpi = 150)
cat("Saved output/figures/top_lgas.png\n")

# 11. REPORT OUTPUTS: sentences and tables for the report -----------------------------------------------
messages <- key_messages(linelist, population)
writeLines(messages)

dir.create(here("output", "tables"), recursive = TRUE, showWarnings = FALSE)
write_csv(trend,       here("output", "tables", "weekly_trend.csv"))
write_csv(incidence,   here("output", "tables", "incidence_by_state.csv"))
write_csv(cfr,         here("output", "tables", "cfr_by_state.csv"))
write_csv(age_sex,     here("output", "tables", "age_sex.csv"))
write_csv(state_signal, here("output", "tables", "state_signal.csv"))
write_csv(top_lga_tbl, here("output", "tables", "top_lgas.csv"))
cat("Saved 6 tables to output/tables/\n")

writeLines(messages, here("output", "key_messages.txt"))
cat("Saved output/key_messages.txt\n")
cat("Analysis done: ", length(list.files(here("output", "figures"))), " figures, ",
    length(list.files(here("output", "tables"))), " tables, ", length(messages), " key messages\n", sep = "")
