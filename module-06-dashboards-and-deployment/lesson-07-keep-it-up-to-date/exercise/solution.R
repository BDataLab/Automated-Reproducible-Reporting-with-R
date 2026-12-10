# exercise.R: the last lines of a build script, as functions.
summary_line <- function(week_to, n_pdf, n_broken, secs) {
  links <- if (n_broken == 1) "1 broken link" else paste(n_broken, "broken links")
  sprintf("Site for %s built in %.0f s: %d reports, %s", week_to, secs, n_pdf, links)
}

exit_status <- function(n_broken) {
  if (n_broken > 0) 1L else 0L
}
