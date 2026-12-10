# Module 1 glossary

| Term | Plain meaning |
|---|---|
| **Raw data** | The file exactly as it arrived. Never edited |
| **Clean data** | The result after your script fixed the problems |
| **Script** | A file of R code you can run again and again |
| **Project root** | The folder that contains the `.here` file |
| **`here()`** | Builds file paths from the project root, so code works on any computer |
| **Data frame / tibble** | A table: rows are cases, columns are variables |
| **Variable (in R)** | A name that holds a value, like `week <- "2026-W40"` |
| **Pipe `|>`** | "and then": passes the result of one step into the next |
| **`NA`** | R's missing value: "we do not know" |
| **Missing value** | A value that is not recorded. We do not guess it |
| **Impossible value** | A value that cannot be true, such as an age of 999 |
| **Duplicate** | The same case entered more than once |
| **`count()`** | Lists each different value in a column and how often it appears |
| **`mutate()`** | Changes or adds columns |
| **`case_when()`** | Several if/then rules, checked in order |
| **Regular expression (regex)** | A pattern for matching text, like `"(?i) *state$"` |
| **ISO week** | A standard week numbering; `2026-W40` is the 40th week of 2026 |
| **Epi week** | The reporting week used in epidemiology (here we use the ISO week of the report date) |
| **Check / validation** | A rule the data must satisfy; the script stops if it does not |
| **Git** | Software that records the history of your files |
| **Repository** | A project folder together with its Git history |
| **Commit** | A saved snapshot with a message |
| **Push** | Sending your commits to GitHub |
| **`.gitignore`** | A list of files Git should not track |
| **GitHub** | A website that stores Git repositories |
| **Answer key** | `data/clean/linelist_clean.csv`: what correct cleaning produces |
| **Simulated data** | Data invented by a random number generator for training |
