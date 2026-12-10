# exercise.R: a new rule for the workflow checker.
library(yaml)
unnamed_steps <- function(path) {
  wf   <- read_yaml(path)
  rows <- list()
  for (job in names(wf$jobs)) {
    for (i in seq_along(wf$jobs[[job]]$steps)) {
      if (is.null(wf$jobs[[job]]$steps[[i]]$name)) rows[[length(rows) + 1]] <- data.frame(job = job, step = i)
    }
  }
  if (length(rows) == 0) return(data.frame(job = character(), step = integer()))
  do.call(rbind, rows)
}
