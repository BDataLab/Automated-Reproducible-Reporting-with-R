# Module 2 cheat sheet

## Functions
```r
my_fun <- function(x, option = 10) {
  # work with x and option
  result            # the last line is what comes back
}
source(here("R", "my_functions.R"))   # load them (again after every edit)
```

## Many files
```r
files <- list.files(here("data", "raw"), pattern = "^linelist_.*[.]csv$", full.names = TRUE)
raw_weeks <- map(files, read_raw_week)          # list of tables
names(raw_weeks) <- basename(files)
map_int(raw_weeks, nrow)                        # rows per file
raw_all <- list_rbind(raw_weeks)                # one table
```

## Data-quality log
```r
dq_log <- list_rbind(map(raw_weeks, quality_log))
dq_log |> mutate(problems = rowSums(pick(-c(source_file, rows_raw)))) |> arrange(desc(problems))
```

## Guards
```r
problems <- c(
  if (anyDuplicated(df$case_id) > 0) "case_id is not unique",
  if (any(df$age > 110, na.rm = TRUE)) "age out of range"
)
if (length(problems) > 0) stop("Data checks failed:\n  - ", paste(problems, collapse = "\n  - "), call. = FALSE)

result <- try(validate_linelist(broken), silent = TRUE)   # test the guard
cat(conditionMessage(attr(result, "condition")))
```

## Set rows aside
```r
bad  <- !is.na(df$onset_date) & df$onset_date > df$report_date
list(good = df[!bad, ], bad = df[bad, ])
```

## Summaries
```r
df |> group_by(epi_week, state) |>
  summarise(cases = n(), deaths = sum(outcome == "Died", na.rm = TRUE), .groups = "drop")
```

## Key numbers (simulated data)
12 files, 861 raw rows, 847 clean cases (W35 to W46). With week 47: 54 raw rows, 2 rejected, 898 clean cases in 13 weeks.
