# check-git.R: tells you whether your first commits are in place.
# Run it from your project folder after you finish the steps in EXERCISE.md.
library(here)
source(here("R", "course-check.R"))
setwd(here())

git <- function(...) suppressWarnings(system2("git", c(...), stdout = TRUE, stderr = TRUE))

check_that("this project folder is a Git repository", dir.exists(".git"))
log <- git("log", "--oneline")
check_that("you have at least 2 commits", length(log) >= 2 && !any(grepl("fatal", log)))
check_that("you have a .gitignore file", file.exists(".gitignore"))
check_that("the .gitignore keeps output/ out of Git", file.exists(".gitignore") && any(grepl("^output/?$", readLines(".gitignore"))))
status <- git("status", "--porcelain")
check_that("nothing is left uncommitted", length(status) == 0)
remote <- git("remote")
if (length(remote) == 0) cat("  - (optional) no GitHub remote yet: add one to share your work
") else cat("  - GitHub remote found:", remote[1], "
")
check_summary()
