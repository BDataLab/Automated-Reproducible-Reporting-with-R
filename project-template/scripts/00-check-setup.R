# 00-check-setup.R
# Run this once after installing everything. It tells you what is ready and what is missing.
# How: open this file in RStudio or Positron and press Source (or run the whole file).

cat("Checking your set-up...\n\n")
ok <- TRUE
tick  <- function(msg) cat("  ✔ ", msg, "\n", sep = "")
cross <- function(msg) { cat("  ✘ ", msg, "\n", sep = ""); ok <<- FALSE }

# 1. R version
v <- getRversion()
if (v >= "4.2.0") tick(paste("R", v)) else cross(paste("R", v, "is too old: install R 4.2 or newer"))

# 2. Packages
pkgs <- c("readr", "dplyr", "stringr", "lubridate", "here")
for (p in pkgs) {
  if (requireNamespace(p, quietly = TRUE)) tick(paste("package", p)) else cross(paste0("package ", p, " is missing: install.packages(\"", p, "\")"))
}

# 3. Project folder and data
if (requireNamespace("here", quietly = TRUE)) {
  root <- here::here()
  cat("\n  Project root (here()):", root, "\n")
  files <- list.files(file.path(root, "data", "raw"), pattern = "^linelist_.*[.]csv$")
  if (length(files) == 12) tick("12 raw data files found in data/raw") else cross(paste("expected 12 raw data files, found", length(files), "(is your working folder the project folder?)"))
}

# 4. Git (needed from lesson 3)
git <- tryCatch(suppressWarnings(system2("git", "--version", stdout = TRUE, stderr = TRUE)), error = function(e) NULL)
if (length(git) > 0 && grepl("git version", git[1])) tick(git[1]) else cross("Git not found (install it before lesson 3)")

# 5. Quarto (needed from Module 4; optional now)
q <- tryCatch(suppressWarnings(system2("quarto", "--version", stdout = TRUE, stderr = TRUE)), error = function(e) NULL)
if (length(q) > 0 && grepl("^[0-9]+[.][0-9]+", q[1])) tick(paste("Quarto", q[1])) else cat("  - Quarto not found. Not needed yet: you install it in Module 4.\n")

cat("\n", if (ok) "Everything you need for Module 1 is ready.\n" else "Fix the crosses above, then run this file again.\n", sep = "")
