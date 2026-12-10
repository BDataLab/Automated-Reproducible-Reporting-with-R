# Lesson 2.3: All weeks in one run
**Video length:** about 11 minutes · **Practice:** 25 minutes · **Quiz:** 5 questions

## In this lesson
- Find all the raw files with `list.files()`
- Read them all with `map()`, which applies a function to every item
- Stack them with `list_rbind()`, and clean the whole table in one call
- Check the result against the answer key for all 12 weeks

## Step files (`code/`)
| Folder | What it adds | Check result |
|---|---|---|
| `step-01-list-files/` | `files <- list.files(...)` | `Files found: 12` |
| `step-02-read-all/` | `raw_weeks <- map(files, read_raw_week)` | rows per file: W35 23 ... W42 107 ... W46 53 |
| `step-03-combine-and-clean/` | `list_rbind()` then `clean_linelist()` | `Raw rows: 861  Clean rows: 847` |
| `step-04-check-with-key/` | compares with the answer key | `Matches the answer key: 847 cases in 12 weeks` |

## The code you write
```r
files <- list.files(here("data", "raw"), pattern = "^linelist_.*[.]csv$", full.names = TRUE)

raw_weeks <- map(files, read_raw_week)
names(raw_weeks) <- basename(files)
map_int(raw_weeks, nrow)

raw_all  <- list_rbind(raw_weeks)
linelist <- clean_linelist(raw_all)
```

## The ideas
| Idea | Meaning |
|---|---|
| `list.files()` | The files in a folder that match a pattern |
| `pattern = "^linelist_.*[.]csv$"` | Starts with `linelist_`, ends with `.csv` |
| `map(x, f)` | Apply `f` to every item of `x`; returns a **list** |
| `map_int(x, f)` | Same, but returns a vector of integers |
| `list_rbind()` | Stack a list of tables into one table |
| list | A container holding several objects (here: 12 tables) |

## Why 861 becomes 847
14 rows were duplicates of a case reported twice. `clean_linelist()` keeps one row per `case_id`. The data-quality log (next lesson) records exactly where they were.

## Common mistakes
| Problem | Fix |
|---|---|
| `Files found: 0` | Wrong working folder, or the files are not in `data/raw/`. Check `here()` |
| Twelve tables but one is empty | A file was opened and saved by hand. Re-copy it from the course folder |
| Row count is not 861 | You have extra or missing files in `data/raw/` (for example the W47 file before lesson 2.7) |
| `map()` result is a list and you wanted a table | Stack it with `list_rbind()` |

## Next
Lesson 2.4: a data-quality log, a table of what was wrong in each file.
