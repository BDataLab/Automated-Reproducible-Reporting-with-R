# exercise.R: is the folder ready to publish?
# Before you put a folder on the web, check it. A folder is ready when:
#   1. it has an index.html
#   2. it has a ".nojekyll" file
#   3. no link in its pages is broken (use check_links() from R/site_helpers.R)
#   4. no page points to a file on YOUR computer (for example href="file:///C:/Users/...")
source(here::here("R", "site_helpers.R"))

# TODO: write the function publish_ready(dir). It returns TRUE if all four are true, otherwise FALSE.
publish_ready <- function(dir) {

}
