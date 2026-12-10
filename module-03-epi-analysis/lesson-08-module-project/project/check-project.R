# check-project.R: checks your Module 3 project.
# Run it from your project folder AFTER you have run scripts/03-analysis.R.

library(readr)
library(dplyr)
library(here)
source(here("R", "course-check.R"))

safe <- function(expr) tryCatch(expr, error = function(e) FALSE)
tab <- function(name) {
  f <- here("output", "tables", name)
  if (file.exists(f)) read_csv(f, show_col_types = FALSE) else NULL
}
fig_ok <- function(name) {
  f <- here("output", "figures", name)
  file.exists(f) && file.size(f) > 5000
}

cat("\nFigures\n")
check_that("the 6 figures from the lessons were saved",
           all(vapply(c("epi_curve.png", "epi_curve_by_state.png", "incidence_by_state.png",
                        "cfr_by_state.png", "age_sex_pyramid.png", "weekly_trend.png"), fig_ok, TRUE)))
check_that("your new figure output/figures/top_lgas.png was saved", fig_ok("top_lgas.png"))

cat("\nTables from the lessons\n")
inc <- tab("incidence_by_state.csv")
check_that("incidence: Borno 6.6 and Niger 2.2 cases per 100,000",
           safe(inc$incidence_per_100k[inc$state == "Borno"] == 6.6 && inc$incidence_per_100k[inc$state == "Niger"] == 2.2))
cfr <- tab("cfr_by_state.csv")
check_that("CFR: Lagos 7.1% (3.5 to 12.7)",
           safe({ l <- cfr[cfr$state == "Lagos", ]; l$cfr_pct == 7.1 && l$lower == 3.5 && l$upper == 12.7 }))
trend <- tab("weekly_trend.csv")
check_that("weekly trend: 12 weeks, peak 102 in 2026-W42",
           safe(nrow(trend) == 12 && trend$epi_week[which.max(trend$cases)] == "2026-W42" && max(trend$cases) == 102))
check_that("weekly trend: 4 rising weeks (W37 to W40)",
           safe(identical(trend$epi_week[trend$rising], c("2026-W37", "2026-W38", "2026-W39", "2026-W40"))))
sig <- tab("state_signal.csv")
check_that("signal: Niger is flagged (28 cases against an average of 13)",
           safe(identical(sig$state[sig$signal], "Niger") && sig$latest_cases[sig$state == "Niger"] == 28))
ag <- tab("age_sex.csv")
check_that("age and sex: 5 age groups, 847 cases in total", safe(nrow(ag) == 5 && sum(ag$total) == 847))

cat("\nYour new table\n")
top <- tab("top_lgas.csv")
check_that("output/tables/top_lgas.csv exists with 5 rows and the columns lga, state, cases, percent",
           safe(nrow(top) == 5 && all(c("lga", "state", "cases", "percent") %in% names(top))))
check_that("the top 5 LGAs: Maiduguri 117, Enugu North 83, Konduga 68, Jere 60, Ikeja 55",
           safe(identical(top$lga, c("Maiduguri", "Enugu North", "Konduga", "Jere", "Ikeja")) &&
                  identical(as.integer(top$cases), c(117L, 83L, 68L, 60L, 55L))))
check_that("Maiduguri is 13.8% of all cases", safe(top$percent[1] == 13.8))

cat("\nYour new key message\n")
msg_file <- here("output", "key_messages.txt")
msg <- if (file.exists(msg_file)) readLines(msg_file) else character()
check_that("output/key_messages.txt has 6 sentences", safe(length(msg) == 6))
check_that("one sentence names Maiduguri and 117 cases", safe(any(grepl("Maiduguri", msg) & grepl("117", msg))))
check_summary()
