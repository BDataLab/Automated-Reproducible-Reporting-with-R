# make-w47.R
# Builds the "surprise" week for lesson 2.7: linelist_2026-W47.csv (SIMULATED).
# It is based on week 46, with new case IDs and dates moved forward one week, and three
# deliberate surprises: a new state spelling ("Niger-State"), two rows whose onset date is after
# the report date, and one double entry.
# Run from the course folder:   Rscript tools/make-w47.R
suppressPackageStartupMessages({library(readr); library(dplyr); library(lubridate); library(stringr)})
set.seed(47)

w46 <- read_csv("project-template/data/raw/linelist_2026-W46.csv", col_types = cols(.default = col_character()))
all_ids <- unlist(lapply(list.files("project-template/data/raw", full.names = TRUE),
                         function(f) read_csv(f, col_types = cols(.default = col_character()))$case_id))
next_id <- max(as.integer(sub("CH-", "", all_ids))) + 1L

shift_date <- function(x) {                      # +7 days, keeping the original style
  dayfirst <- str_detect(x, "/")
  d <- as_date(parse_date_time(x, orders = c("Ymd", "dmY"))) + 7
  ifelse(is.na(d), x, ifelse(dayfirst, format(d, "%d/%m/%Y"), format(d, "%Y-%m-%d")))
}
w47 <- w46 |>
  mutate(case_id = sprintf("CH-%05d", next_id + row_number() - 1L),
         report_date = shift_date(report_date),
         onset_date = shift_date(onset_date))

# surprise 1: a new spelling of Niger (three rows)
niger <- which(str_to_lower(str_remove(w47$state, "(?i) *state$")) == "niger")
w47$state[head(niger, 3)] <- "Niger-State"
# surprise 2: two rows with onset AFTER report (impossible)
iso <- which(!str_detect(w47$report_date, "/") & !str_detect(w47$onset_date, "/") & !is.na(w47$onset_date) & w47$onset_date != "")
pick <- iso[c(4, 9)]
w47$onset_date[pick] <- format(as_date(w47$report_date[pick]) + 3, "%Y-%m-%d")
# surprise 3: one double entry
w47 <- bind_rows(w47, w47[12, ])

dir <- "module-02-cleaning-pipelines/lesson-07-when-the-data-surprises-you/data"
dir.create(dir, recursive = TRUE, showWarnings = FALSE)
write_csv(w47, file.path(dir, "linelist_2026-W47.csv"), quote = "all")
cat("Wrote", nrow(w47), "rows; Niger-State:", sum(w47$state == "Niger-State"), "; late onsets:", length(pick), "\n")
