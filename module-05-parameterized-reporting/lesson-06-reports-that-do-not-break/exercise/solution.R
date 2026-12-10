# exercise.R: is this text a week?

check_week_format <- function(week_to) {
  grepl("^\\d{4}-W\\d{2}$", week_to)
}
