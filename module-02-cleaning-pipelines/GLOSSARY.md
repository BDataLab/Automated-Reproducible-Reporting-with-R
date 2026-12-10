# Module 2 glossary
| Term | Meaning |
|---|---|
| function | A named recipe: inputs (arguments) in, a result out |
| argument | An input to a function, such as `raw` or `max_age` |
| default value | The value an argument takes when you do not give one (`max_age = 110`) |
| `source()` | Run a file so the functions inside it become available |
| `here()` | Build a path from the project folder |
| list | A container that holds several objects, for example 12 tables |
| `map()` | Apply a function to every item of a list; returns a list |
| `list_rbind()` | Stack a list of tables into one table |
| pipeline | A script that goes from raw files to checked results, in one run |
| data-quality log | A table of how many problems of each kind were found in each file |
| guard | A check that stops the pipeline when the data are not fit to use |
| `stop()` | Stop the script with an error message |
| `stopifnot()` | A short guard: stop with a message if a condition is FALSE |
| `invisible()` | Return a value without printing it |
| `try()` | Run code and keep going even if it fails (used to test guards) |
| quarantine | Put suspicious rows in a separate file instead of losing them |
| regex | A pattern for text, such as `"(?i)[ -]*state$"` |
| answer key | The official clean data we compare our result with |
| CFR | Case fatality rate: deaths ÷ cases × 100 |
| epi week | Reporting week in the form `2026-W40` |
