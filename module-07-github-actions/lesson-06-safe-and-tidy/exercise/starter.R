# exercise.R: a new rule for the workflow checker.
# Every step should have a name, so that the run page tells a story: "Build the site", not "Run Rscript ...".
# TODO: write unnamed_steps(path). It reads the workflow file at `path` and returns a table
# (data.frame) with one row for each step that has no name, with the columns job and step (the number of the step).
# When all steps have names, it returns a table with no rows.
library(yaml)
unnamed_steps <- function(path) {

}
