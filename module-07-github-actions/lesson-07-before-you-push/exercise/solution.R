# exercise.R: is the week the user typed a real week?
valid_week <- function(x) {
  if (length(x) != 1 || is.na(x)) return(FALSE)
  if (!grepl("^[0-9]{4}-W[0-9]{2}$", x)) return(FALSE)
  n <- as.integer(substr(x, 7, 8))
  n >= 1 && n <= 53
}
