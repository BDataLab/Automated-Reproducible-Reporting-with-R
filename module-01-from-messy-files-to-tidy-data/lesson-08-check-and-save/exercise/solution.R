# Exercise 8: SOLUTION
library(here)
library(dplyr)
source(here("R", "course-check.R"))
source(here("scripts", "01-clean.R"))     # runs your whole cleaning script and gives you `clean` (week 2026-W40)

epi_week_ok     <- all(grepl("^[0-9]{4}-W[0-9]{2}$", clean$epi_week))
no_future_dates <- all(clean$report_date <= Sys.Date())

bad <- clean
bad$state[1] <- "Zulu"
result <- try(stopifnot("unknown state found" = all(bad$state %in% valid_states)), silent = TRUE)
bad_copy_caught <- inherits(result, "try-error")

check_that("your epi_week check says TRUE", isTRUE(epi_week_ok))
check_that("your future-dates check says TRUE", isTRUE(no_future_dates))
check_that("your check caught the broken copy", isTRUE(bad_copy_caught))
check_that("the real data was left untouched (no state called Zulu)", !any(clean$state == "Zulu"))
check_that("the clean file was saved to output/", file.exists(here("output", "linelist_2026-W40_clean.csv")))
check_summary()
