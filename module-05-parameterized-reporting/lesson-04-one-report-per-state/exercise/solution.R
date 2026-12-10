# exercise.R: two reports in one loop

library(here)
library(readr)
library(purrr)
source(here("R", "render_helpers.R"))

results <- map(c("Kano", "Niger"), render_report) |> list_rbind()
write_csv(results, here("output", "reports", "exercise-results.csv"))
