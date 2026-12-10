# Module 3: Epi analysis
**Module length:** 8 lessons, about 85 minutes of video (planned, not yet recorded), about 4 hours of practice · **Level:** you finished Module 2 · **Prerequisites:** the clean data (`data/clean/`) and the packages below

## The promise
By the end of this module one script turns the clean line list into **figures, tables and sentences** that describe an outbreak by time, place and person, with rates, honest uncertainty and simple alerts, ready to go into a report.

## Install once
```r
install.packages(c("ggplot2", "tidyr", "purrr"))   # you already have readr, dplyr and here
```

## What you will be able to do
1. Describe cases by **time, place and person** with one reusable function
2. Draw and save an **epi curve**, overall and by state, and find the peak
3. Compare places with **rates per 100,000**, not counts
4. Report a **case fatality rate with a confidence interval**, and say what you cannot claim
5. Group ages and draw an **age-sex pyramid**
6. Smooth a trend, flag **rising weeks**, and check each state's **latest week**
7. Make **key messages** that write themselves from the data, and save every table and figure for the report

## Lessons
| # | Lesson | Video | Practice | What you make |
|---|---|---|---|---|
| 3.1 | Time, place and person | 11 min | 25 min, self-checked | `count_pct()` |
| 3.2 | The epi curve | 12 min | 25 min, self-checked | `output/figures/epi_curve*.png` |
| 3.3 | Rates, not counts | 11 min | 25 min, self-checked | `incidence_table()` |
| 3.4 | Case fatality and uncertainty | 12 min | 25 min, self-checked | `cfr_ci()`, `cfr_table()` |
| 3.5 | Age and sex | 10 min | 20 min, self-checked | the age-sex pyramid |
| 3.6 | Trends and alerts | 12 min | 20 min, self-checked | `weekly_trend()`, `latest_week_signal()` |
| 3.7 | Key messages and report tables | 11 min | 25 min, self-checked | `output/tables/`, `key_messages.txt` |
| 3.8 | Module project and wrap-up | 6 min | 60 to 90 min, checked | top LGAs table, chart, message |

## How to work through each lesson
1. **Read** the lesson page (`README.md`) for 2 minutes.
2. **Watch** the video, and **type along**.
3. **Compare** with the step folders in `code/` if you get stuck.
4. **Do the practice exercise** (`exercise/`). Try for 10 minutes before opening a hint.
5. **Take the quiz** (`QUIZ.md`).

## Files in every lesson folder
| Path | What it is |
|---|---|
| `README.md` | The written version of the lesson |
| `SCRIPT.md` | The recording script (instructor only) |
| `code/start/`, `step-NN-name/`, `end/` | The project files (`R/epi_functions.R`, `scripts/03-analysis.R`) after every step. Copy a folder's contents into your project |
| `exercise/` | `EXERCISE.md`, `starter.R`, `solution.R` with self-checks |
| `QUIZ.md` | Quick check with answers |

## The files that grow
**`R/epi_functions.R`** (your functions) and **`scripts/03-analysis.R`** (the script that uses them). Each lesson's `code/start/` is where you should be at the start, and `code/end/` is where you should be at the end.

## The data
Simulated. State and LGA names are real Nigerian places; every case is invented. State populations in `data/reference/population.csv` are 2006 census counts, used only as illustrative denominators. See `../DISCLAIMER.md`. This module reads `data/clean/linelist_clean.csv` (12 weeks, 847 cases), so everyone gets the same numbers.

## After this module
**Module 4**: Quarto reports and Typst templates, where these figures, tables and key messages go into a report.
