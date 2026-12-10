# scripts/07-check-workflow.R
# Check the workflow file. Exit status 0 = fine, 1 = problems found.
#
# Usage:   Rscript scripts/07-check-workflow.R

library(here)
source(here("R", "workflow_helpers.R"))

problems <- check_workflow()
if (nrow(problems) == 0) {
  cat("Workflow looks fine: no problems found\n")
} else {
  print(as.data.frame(problems), right = FALSE)
  cat(sprintf("\n%d problem(s) found in the workflow\n", nrow(problems)))
  quit(status = 1)
}
