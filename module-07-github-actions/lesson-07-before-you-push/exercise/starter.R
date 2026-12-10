# exercise.R: is the week the user typed a real week?
# The workflow passes a week to the build script. A typo would make 7 failed reports. Check it first.
# TODO: write valid_week(x). It returns TRUE for a week like "2026-W44" and FALSE for anything else:
#   year (4 digits), a dash, a capital W, and the week number with 2 digits from 01 to 53.
#   FALSE for: "2026-44", "W44", "2026-W5", "2026-W54", "2026-W00", "", NA
valid_week <- function(x) {

}
