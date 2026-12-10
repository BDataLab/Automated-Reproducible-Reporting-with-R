# report_helpers.R
# Small helpers for the Quarto report (Modules 4 and 5).
#
# SIMULATED DATA: state and LGA names are real places, but every case is invented.

# A row of KPI boxes. Returns raw Typst for a Quarto chunk with  results: asis
kpi_row <- function(values, labels) {
  boxes <- paste0('kpi("', values, '", "', labels, '")', collapse = ", ")
  paste0("```{=typst}\n#grid(columns: (1fr,) * ", length(values), ", gutter: 8pt, ", boxes, ")\n```")
}

# Key messages for a report about ONE state.
#   df         the cases of that state
#   all_df     all cases (same weeks), to compare with the country
#   population the state populations
state_messages <- function(df, all_df, population) {
  area   <- df$state[1]
  n      <- nrow(df)
  deaths <- sum(df$outcome == "Died", na.rm = TRUE)
  cfr    <- cfr_ci(deaths, n)
  inc    <- incidence_table(df, population)$incidence_per_100k
  nat    <- round(nrow(all_df) / sum(population$population) * 100000, 1)
  peak_n <- max(count(df, epi_week)$n)
  lga    <- count(df, lga, name = "cases") |> arrange(desc(cases)) |> slice_head(n = 1)
  c(
    sprintf("%d cases were reported in %s in %d weeks (%s to %s).",
            n, area, n_distinct(df$epi_week), min(df$epi_week), max(df$epi_week)),
    sprintf("%s accounts for %.1f%% of the %d cases reported in the country.", area, n / nrow(all_df) * 100, nrow(all_df)),
    sprintf("Incidence in %s was %.1f cases per 100,000 people (all states together: %.1f).", area, inc, nat),
    sprintf("%d %s died (CFR %.1f%%, 95%% CI %.1f to %.1f).",
            deaths, if (deaths == 1) "case" else "cases", cfr[["cfr_pct"]], cfr[["lower"]], cfr[["upper"]]),
    sprintf("The peak week was %s, with %d cases. %s had the most cases of any LGA: %d.",
            peak_week(df), peak_n, lga$lga, lga$cases)
  )
}
