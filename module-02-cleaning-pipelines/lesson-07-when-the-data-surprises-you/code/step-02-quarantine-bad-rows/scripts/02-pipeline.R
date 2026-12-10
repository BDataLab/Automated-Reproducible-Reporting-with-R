# 02-pipeline.R
# Module 2: read, clean, check and summarise the weekly line lists.
#
# SIMULATED DATA: state and LGA names are real places, but every case is invented.
# Run this file from your project folder (the one that contains data/, R/ and scripts/).

library(readr)
library(dplyr)
library(purrr)
library(here)

source(here("R", "clean_linelist.R"))

# 1. FIND THE FILES -------------------------------------------------------------
files <- list.files(here("data", "raw"), pattern = "^linelist_.*[.]csv$", full.names = TRUE)
cat("Files found:", length(files), "\n")

# 2. READ ALL WEEKS: a list with one table per file ---------------------------
raw_weeks <- map(files, read_raw_week)
names(raw_weeks) <- basename(files)
map_int(raw_weeks, nrow)

# 3. COMBINE AND CLEAN -----------------------------------------------------------
raw_all <- list_rbind(raw_weeks)
linelist <- clean_linelist(raw_all)
cat("Raw rows:", nrow(raw_all), " Clean rows:", nrow(linelist), "\n")

# Compare with the official answer key (it covers 2026-W35 to 2026-W46)
key <- read_csv(here("data", "clean", "linelist_clean.csv"), show_col_types = FALSE)
in_key <- filter(linelist, epi_week %in% unique(key$epi_week))
stopifnot("same cases as the answer key" = setequal(in_key$case_id, key$case_id))
cat("Matches the answer key: ", nrow(key), " cases in ", n_distinct(key$epi_week), " weeks\n", sep = "")

# 4. DATA-QUALITY LOG: what was wrong in each file ---------------------------------
dq_log <- list_rbind(map(raw_weeks, quality_log))
print(dq_log)

dir.create(here("output"), showWarnings = FALSE)
write_csv(dq_log, here("output", "data_quality_log.csv"))

# Which files needed the most fixing?
dq_log |>
  mutate(problems = rowSums(pick(-c(source_file, rows_raw)))) |>
  arrange(desc(problems)) |>
  select(source_file, rows_raw, problems) |>
  head(3)

# 5. CHECK: set aside impossible rows, then stop if anything else is wrong -----------
split <- split_bad_rows(linelist)
linelist <- split$good
if (nrow(split$bad) > 0) {
  write_csv(split$bad, here("output", "rejected_rows.csv"))
  cat(nrow(split$bad), "row(s) rejected: see output/rejected_rows.csv\n")
}
linelist <- validate_linelist(linelist)
cat("All data checks passed\n")

# Test the guard on a deliberately broken copy (safe to delete later)
broken <- linelist
broken$state[1] <- "Kanoo"
broken$sex[2]   <- "X"
result <- try(validate_linelist(broken), silent = TRUE)
cat(conditionMessage(attr(result, "condition")), "\n")

# 6. SUMMARISE: cases and deaths per week and state --------------------------------
weekly_summary <- linelist |>
  group_by(epi_week, state) |>
  summarise(cases = n(), deaths = sum(outcome == "Died", na.rm = TRUE), .groups = "drop")

weekly_summary |> filter(epi_week == "2026-W40")

key_summary <- read_csv(here("data", "clean", "weekly_summary.csv"), show_col_types = FALSE)
ours <- weekly_summary |> filter(epi_week %in% unique(key_summary$epi_week))
stopifnot("weekly summary matches the answer key" =
            isTRUE(all.equal(as.data.frame(ours), as.data.frame(key_summary), check.attributes = FALSE)))
cat("The weekly summary matches the answer key (", nrow(key_summary), " rows)\n", sep = "")

# 7. SAVE ------------------------------------------------------------------------------
write_csv(linelist, here("output", "linelist_clean.csv"))
write_csv(weekly_summary, here("output", "weekly_summary.csv"))
cat("Pipeline done: ", nrow(linelist), " clean cases in ", n_distinct(linelist$epi_week),
    " weeks saved to output/\n", sep = "")
