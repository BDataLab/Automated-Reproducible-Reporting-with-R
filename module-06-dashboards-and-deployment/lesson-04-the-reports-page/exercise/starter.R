# exercise.R: choose the reports to show.
# The manifest lists every report that was made, for several weeks. The reports page should show only the
# NEWEST week, and only the reports that worked.
source(here::here("R", "site_helpers.R"))

# TODO: write the function latest_reports(manifest).
# It gets a manifest (a table with the columns state, week_to, file, status)
# and returns only the rows of the newest week_to, whose status is "ok".
latest_reports <- function(manifest) {

}
