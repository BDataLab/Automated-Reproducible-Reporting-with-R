# here-demo.R
# What does here() do? Run this from your project folder.
library(here)

here()                                   # the root of your project: the folder that holds the .here file
here("data", "raw")                      # a path built from the root, whatever computer you are on
file.exists(here("data", "raw", "linelist_2026-W40.csv"))   # TRUE if the file is there

# The portable way to read a file:   read_csv(here("data", "raw", "linelist_2026-W40.csv"))
# The fragile way (never do this):   read_csv("C:/Users/Ada/Desktop/my work/data.csv")
