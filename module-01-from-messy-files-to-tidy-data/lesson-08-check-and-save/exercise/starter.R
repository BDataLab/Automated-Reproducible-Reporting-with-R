# Exercise 8: write your own checks, and make one fail on purpose

library(here)
library(dplyr)
source(here("R", "course-check.R"))
source(here("scripts", "01-clean.R"))     # runs your whole cleaning script and gives you `clean` (week 2026-W40)

# TODO 1: does every epi_week look like "2026-W40" (4 digits, a W, 2 digits)?
#   Store TRUE or FALSE in `epi_week_ok`.
#   hint: all(grepl("^[0-9]{4}-W[0-9]{2}$", clean$epi_week))
epi_week_ok <- NULL

# TODO 2: is every report_date today or earlier?  Store TRUE or FALSE in `no_future_dates`.
#   hint: all(clean$report_date <= Sys.Date())
no_future_dates <- NULL

# TODO 3: break a COPY of the data on purpose, and prove your state check catches it.
#   Make a copy:  bad <- clean   then set  bad$state[1] <- "Zulu"
#   Then run the state check on `bad` inside try(..., silent = TRUE).
#   Store TRUE in `bad_copy_caught` if the check produced an error.
#   hint: result <- try(stopifnot("unknown state found" = all(bad$state %in% valid_states)), silent = TRUE)
#         bad_copy_caught <- inherits(result, "try-error")
bad_copy_caught <- NULL


# ---- self-check: do not edit below this line ----
check_that("your epi_week check says TRUE", isTRUE(epi_week_ok))
check_that("your future-dates check says TRUE", isTRUE(no_future_dates))
check_that("your check caught the broken copy", isTRUE(bad_copy_caught))
check_that("the real data was left untouched (no state called Zulu)", !any(clean$state == "Zulu"))
check_that("the clean file was saved to output/", file.exists(here("output", "linelist_2026-W40_clean.csv")))
check_summary()
