# Self-check helper for the practice exercises.
# You do not need to edit this file. Load it with:  source(here::here("R", "course-check.R"))
#
# check_that("what you expect", condition)  prints a tick or a cross, and keeps count.

.course_results <- new.env()
.course_results$pass <- 0L
.course_results$fail <- 0L

check_that <- function(label, condition) {
  ok <- isTRUE(condition)
  if (ok) {
    .course_results$pass <- .course_results$pass + 1L
    cat("  ✔ ", label, "\n", sep = "")
  } else {
    .course_results$fail <- .course_results$fail + 1L
    cat("  ✘ ", label, "   <-- not yet, check your code\n", sep = "")
  }
  invisible(ok)
}

check_summary <- function() {
  p <- .course_results$pass; f <- .course_results$fail
  if (f == 0L && p > 0L) {
    cat("\nAll ", p, " checks passed. Well done!\n", sep = "")
  } else {
    cat("\n", p, " passed, ", f, " not yet. Use the hints if you are stuck.\n", sep = "")
  }
  .course_results$pass <- 0L; .course_results$fail <- 0L
  invisible(f == 0L)
}
