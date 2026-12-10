# exercise.R: is the folder ready to publish?
source(here::here("R", "site_helpers.R"))

publish_ready <- function(dir) {
  pages <- list.files(dir, pattern = "[.]html$", full.names = TRUE)
  html  <- unlist(lapply(pages, readLines, warn = FALSE, encoding = "UTF-8"))
  file.exists(file.path(dir, "index.html")) &&
    file.exists(file.path(dir, ".nojekyll")) &&
    nrow(check_links(dir)) == 0 &&
    !any(grepl("file:///", html, fixed = TRUE))
}
