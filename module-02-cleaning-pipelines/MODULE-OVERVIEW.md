# Module 2: Cleaning pipelines
**Module length:** 8 lessons, about 85 minutes of video (planned, not yet recorded), about 4 hours of practice · **Level:** you finished Module 1 · **Prerequisites:** your Module 1 cleaning script, or the files in `lesson-01.../code/start/`

## The promise
By the end of this module you can run **one command** that reads every weekly file, cleans it, records what was wrong, refuses to continue when the data are not fit to use, and saves checked results.

## What you will be able to do
1. Turn cleaning code into **functions** kept in `R/` and load them with `source()`
2. Read many files at once with `list.files()`, `map()` and `list_rbind()`
3. Build a **data-quality log**: what was wrong in each file, and how often
4. Write **guards** that collect every problem and stop the pipeline with a clear message, and **test** them
5. Summarise cases and deaths by week and state, and prove the result against an answer key
6. Decide when a pipeline should **stop** and when it should **set rows aside**
7. Cope with a new week that contains surprises

## Lessons
| # | Lesson | Video | Practice | What you make |
|---|---|---|---|---|
| 2.1 | From one script to a function | 12 min | 25 min, self-checked | `R/clean_linelist.R` |
| 2.2 | Read weeks with a function | 9 min | 20 min, self-checked | `read_raw_week()`, `week_file()` |
| 2.3 | All weeks in one run | 11 min | 25 min, self-checked | 861 raw rows, 847 clean |
| 2.4 | The data-quality log | 11 min | 20 min, self-checked | `output/data_quality_log.csv` |
| 2.5 | Checks that stop the pipeline | 12 min | 25 min, self-checked | `validate_linelist()` |
| 2.6 | Summaries and the answer key | 9 min | 20 min, self-checked | `output/weekly_summary.csv` |
| 2.7 | When the data surprise you | 12 min | 25 min, self-checked | a pipeline that survives week 47 |
| 2.8 | Module project and wrap-up | 6 min | 60 to 90 min, checked | log column, new check, reflection |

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
| `code/start/`, `step-NN-name/`, `end/` | The project files (`R/clean_linelist.R`, `scripts/02-pipeline.R`) after every step. Copy a folder's contents into your project |
| `exercise/` | `EXERCISE.md`, `starter.R`, `solution.R` with self-checks |
| `QUIZ.md` | Quick check with answers |

## The files that grow
Two files grow through the module: **`R/clean_linelist.R`** (your functions) and **`scripts/02-pipeline.R`** (the script that uses them). Each lesson's `code/start/` is where you should be at the start, and `code/end/` is where you should be at the end.

## The data
Simulated. State and LGA names are real Nigerian places; every case is invented. See `../DISCLAIMER.md`. Lesson 2.7 adds a 13th file, week 47, with surprises on purpose.

## After this module
**Module 3**: from clean data to charts and tables for a report.
