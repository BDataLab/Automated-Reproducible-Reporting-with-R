# check-project.R: checks your Module 2 project.
# Run it from your project folder AFTER you have run scripts/02-pipeline.R with week 47 in data/raw.

library(readr)
library(dplyr)
library(here)
source(here("R", "course-check.R"))

safe <- function(expr) tryCatch(expr, error = function(e) FALSE)
read_out <- function(name) {
  f <- here("output", name)
  if (file.exists(f)) read_csv(f, col_types = cols(.default = col_character()), show_col_types = FALSE) else NULL
}
key         <- read_csv(here("data", "clean", "linelist_clean.csv"), col_types = cols(.default = col_character()), show_col_types = FALSE)
key_summary <- read_csv(here("data", "clean", "weekly_summary.csv"), col_types = cols(.default = col_character()), show_col_types = FALSE)

cat("\nThe cleaned line list\n")
ll <- read_out("linelist_clean.csv")
check_that("output/linelist_clean.csv exists", !is.null(ll))
check_that("898 clean cases in 13 weeks (the 12 key weeks plus week 47)",
           safe(nrow(ll) == 898 && n_distinct(ll$epi_week) == 13))
check_that("every case_id appears once", safe(!anyDuplicated(ll$case_id)))
check_that("the 12 key weeks have the same cases as the answer key",
           safe(setequal(ll$case_id[ll$epi_week %in% key$epi_week], key$case_id)))

cat("\nThe weekly summary\n")
ws <- read_out("weekly_summary.csv")
check_that("output/weekly_summary.csv exists", !is.null(ws))
check_that("it has the 63 rows of the answer key, matching exactly, plus week 47",
           safe({
             mine <- ws |> filter(epi_week %in% key_summary$epi_week) |> arrange(epi_week, state)
             ref  <- key_summary |> arrange(epi_week, state)
             nrow(mine) == 63 && all(mine$cases == ref$cases) && all(mine$deaths == ref$deaths) &&
               any(ws$epi_week == "2026-W47")
           }))

cat("\nThe data-quality log\n")
dq <- read_out("data_quality_log.csv")
check_that("output/data_quality_log.csv has one row for each of the 13 files", safe(nrow(dq) == 13))
check_that("it has a column you added: lga_blank", safe("lga_blank" %in% names(dq)))
check_that("lga_blank is a count (no missing numbers)", safe(!anyNA(as.numeric(dq$lga_blank))))

cat("\nRejected rows\n")
rej <- read_out("rejected_rows.csv")
check_that("output/rejected_rows.csv holds the 2 impossible rows of week 47",
           safe(setequal(rej$case_id, c("CH-00851", "CH-00856"))))

cat("\nYour guard\n")
check_that("validate_linelist() stops on a bad epi_week",
           safe({
             env <- new.env()
             sys.source(here("R", "clean_linelist.R"), envir = env)
             bad <- ll |> mutate(report_date = as.Date(report_date), onset_date = as.Date(onset_date),
                                 age = as.numeric(age))
             stopifnot(!inherits(try(env$validate_linelist(bad), silent = TRUE), "try-error"))   # the real data pass
             bad$epi_week[1] <- "2026-40"
             inherits(try(env$validate_linelist(bad), silent = TRUE), "try-error")
           }))
check_summary()
