# exercise.R: choose the reports to show.
source(here::here("R", "site_helpers.R"))

latest_reports <- function(manifest) {
  ok <- manifest[manifest$status == "ok", ]
  ok[ok$week_to == max(ok$week_to), ]
}
