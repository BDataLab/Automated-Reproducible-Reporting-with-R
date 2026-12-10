# Module 1: From messy files to tidy data
**Module length:** 9 lessons, about 90 minutes of video (planned, not yet recorded), about 4 hours of practice · **Level:** complete beginner · **Prerequisites:** a laptop; no coding experience

## The promise
By the end of this module you can take a messy weekly data file and turn it into a clean, checked, saved table with a **script you can run again**, and share your work on GitHub.

## What you will be able to do
1. Set up a tidy project with `here()` and keep raw data untouched
2. Track and share your work with Git and GitHub, and know what must never go on GitHub
3. Import a CSV as text and inspect it
4. Find data problems systematically with `count()` and a written problem list
5. Clean states, sex, dates, ages and duplicates, checking after every step
6. Prove the result with `stopifnot()` checks, and save it
7. Check your work against an official answer key

## Lessons
| # | Lesson | Video | Practice | What you make |
|---|---|---|---|---|
| 1.1 | Welcome, and the problem we will solve | 6 min | your starting line (10 min) | a note: how long your report takes today |
| 1.2 | Set up your workspace | 11 min | 15 min, self-checked | a working project folder |
| 1.3 | Git and GitHub essentials | 12 min | 25 min, self-checked | two commits (and a GitHub repository) |
| 1.4 | Import and inspect the data | 10 min | 20 min, self-checked | `scripts/01-clean.R` begins |
| 1.5 | Find the problems before you fix them | 11 min | 25 min, self-checked | a problem list |
| 1.6 | Clean the missing values, states and sex | 11 min | 25 min, self-checked | `clean` (part 1) |
| 1.7 | Clean the dates, ages and duplicates | 12 min | 30 min, self-checked | `clean` (complete) |
| 1.8 | Prove it is clean: checks, saving, first commit | 10 min | 25 min, self-checked | a checked, saved result |
| 1.9 | Module project and wrap-up | 6 min | 60 to 90 min, checked against the answer key | a cleaned week 41 |

## How to work through each lesson
1. **Read** the lesson page (`README.md`) for 2 minutes.
2. **Watch** the video, and **type along** (pause often).
3. **Compare** with the step files in `code/` if you get stuck.
4. **Do the practice exercise** (`exercise/`). Try for 10 minutes before opening a hint.
5. **Take the quiz** (`QUIZ.md`).

## Files in every lesson folder
| Path | What it is |
|---|---|
| `README.md` | The written version of the lesson: key ideas, code, common mistakes |
| `SCRIPT.md` | The recording script (instructor only) |
| `code/` | `start.R`, `step-NN-name.R`, `end.R`: the code after every step |
| `exercise/EXERCISE.md`, `starter.R`, `solution.R` | Practice with self-checks, hints and a solution |
| `QUIZ.md` | Quick check, with answers and explanations |

## The one script that grows
Lessons 1.4 to 1.8 build **one** script, `scripts/01-clean.R`. Each lesson's `code/start.R` is where you should be at the start, and `code/end.R` is where you should be at the end.

## The data
Simulated. State and LGA names are real Nigerian places; every case is invented. See `../DISCLAIMER.md`.

## After this module
**Module 2: Cleaning pipelines**: functions, all 12 weeks in one run, a data-quality log, and checks that stop the whole pipeline.
