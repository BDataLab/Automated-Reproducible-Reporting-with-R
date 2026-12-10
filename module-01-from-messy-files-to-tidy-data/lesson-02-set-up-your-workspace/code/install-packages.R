# install-packages.R
# Installs the five packages Module 1 uses. Safe to run more than once.
needed  <- c("readr", "dplyr", "stringr", "lubridate", "here")
missing <- setdiff(needed, rownames(installed.packages()))

if (length(missing) > 0) {
  message("Installing: ", paste(missing, collapse = ", "))
  install.packages(missing)
} else {
  message("All packages are already installed.")
}
