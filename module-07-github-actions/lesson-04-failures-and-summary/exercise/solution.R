# exercise.R: the summary of a build, as Markdown.
summary_md <- function(manifest) {
  c("## Weekly site build",
    "",
    sprintf("**%d reports** for %s: %d ok, %d failed.", nrow(manifest), manifest$week_to[1],
            sum(manifest$status == "ok"), sum(manifest$status != "ok")),
    "| Area | Status |",
    "|:-----|:-------|",
    sprintf("| %s | %s |", manifest$state, manifest$status))
}
